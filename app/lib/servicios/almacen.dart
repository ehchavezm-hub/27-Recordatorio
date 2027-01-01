import 'dart:async';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../datos/db.dart';
import '../datos/repositorio.dart';
import '../dominio/fechas.dart';
import '../dominio/repeticion.dart';
import '../dominio/silencio.dart';
import 'avisos.dart';

/// Mantiene en memoria lo que muestran las pantallas y dispara los avisos.
class Almacen extends ChangeNotifier {
  Almacen(this.repo, this.avisos, this.zonaEquipo);

  final Repositorio repo;
  final Avisos avisos;
  final String zonaEquipo;

  List<Recordatorio> recordatorios = [];
  List<Recordatorio> papelera = [];
  List<Categoria> categorias = [];
  List<Lista> listas = [];
  List<Etiqueta> todasEtiquetas = [];
  List<Subtarea> subtareas = [];
  List<Ocurrencia> ocurrencias = [];
  Map<String, List<String>> etiquetas = {};
  Map<String, String> ajustes = {};

  /// Avisos que sonaron y la persona aún no atiende.
  final List<Recordatorio> sonando = [];

  StreamSubscription<void>? _cambios;
  Timer? _reloj;
  late DateTime _revisadoHasta;
  Future<void> _cola = Future.value();
  String _programado = '';

  BaseDatos get db => repo.db;
  String get zona => ajustes['zona'] ?? zonaEquipo;
  bool get silencio => ajustes['silencio'] == '1';
  int get silencioDesde =>
      int.tryParse(ajustes['silencioDesde'] ?? '') ?? 22 * 60;
  int get silencioHasta =>
      int.tryParse(ajustes['silencioHasta'] ?? '') ?? 7 * 60;
  double get escalaTexto => double.tryParse(ajustes['escala'] ?? '') ?? 1;

  Future<void> iniciar({bool conReloj = true}) async {
    await repo.iniciar();
    _revisadoHasta = repo.ahora();
    await repo.registrarIncumplidas();
    await recargar();
    _cambios = db.tableUpdates().listen((_) => recargar());
    if (conReloj) {
      _reloj = Timer.periodic(const Duration(seconds: 10), (_) => revisar());
    }
  }

  Future<void> recargar() => _cola = _cola
      .then((_) => _leer())
      .catchError((Object e) => debugPrint('No se pudo leer la base: $e'));

  Future<void> _leer() async {
    final todos = await (db.select(
      db.recordatorios,
    )..orderBy([(t) => OrderingTerm(expression: t.orden)])).get();
    recordatorios = todos.where((r) => r.borrado == null).toList()
      ..sort((a, b) => momentoDe(a).compareTo(momentoDe(b)));
    papelera = todos.where((r) => r.borrado != null).toList();
    categorias = await db.select(db.categorias).get();
    listas = await db.select(db.listas).get();
    subtareas = await (db.select(
      db.subtareas,
    )..orderBy([(t) => OrderingTerm(expression: t.orden)])).get();
    ocurrencias = await db.select(db.ocurrencias).get();
    todasEtiquetas = await db.select(db.etiquetas).get()
      ..sort(
        (a, b) => a.nombre.toLowerCase().compareTo(b.nombre.toLowerCase()),
      );
    final nombres = {for (final e in todasEtiquetas) e.id: e.nombre};
    etiquetas = {};
    for (final m in await db.select(db.etiquetasDeRecordatorio).get()) {
      final n = nombres[m.etiquetaId];
      if (n != null) (etiquetas[m.recordatorioId] ??= []).add(n);
    }
    ajustes = {
      for (final a in await db.select(db.ajustes).get()) a.clave: a.valor,
    };
    sonando.removeWhere(
      (s) => !recordatorios.any(
        (r) =>
            r.id == s.id &&
            r.fecha == s.fecha &&
            estaActivo(r) &&
            r.pospuestoHasta == s.pospuestoHasta,
      ),
    );
    notifyListeners();
    // Solo se reprograma si cambió algo.
    final proximos = proximosAvisos().take(60).toList();
    final firma = proximos
        .map(
          (a) =>
              '${a.clave}|${a.titulo}|${a.cuerpo}|${a.urgente}|${a.silencioso}',
        )
        .join('\n');
    if (firma != _programado) {
      if (await avisos.programar(proximos)) _programado = firma;
    }
  }

  bool _silencioso(DateTime momento, Recordatorio r) {
    if (!silencio || r.urgente) return false;
    final local = momento.toLocal();
    return enSilencio(
      local.hour * 60 + local.minute,
      silencioDesde,
      silencioHasta,
    );
  }

  Aviso _aviso(Recordatorio r, DateTime momento) => Aviso(
    '${r.id}/${momento.millisecondsSinceEpoch}',
    r.titulo,
    r.descripcion,
    momento,
    urgente: r.urgente,
    silencioso: _silencioso(momento, r),
  );

  /// Incluye varias repeticiones futuras, para que suenen con la app cerrada.
  List<Aviso> proximosAvisos() {
    final ahora = repo.ahora();
    final lista = <Aviso>[];
    for (final r in recordatorios.where(estaActivo)) {
      var momento = momentoDe(r);
      var fecha = r.fecha;
      for (var i = 0; i < 20; i++) {
        if (momento.isAfter(ahora)) lista.add(_aviso(r, momento));
        final sig = siguienteFecha(
          tipo: tipoDe(r),
          actual: fecha,
          inicio: r.inicio,
          intervalo: r.repIntervalo,
          dias: diasDe(r),
        );
        if (sig == null) break;
        fecha = sig;
        momento = instante(sig, r.zona);
      }
    }
    return lista..sort((a, b) => a.momento.compareTo(b.momento));
  }

  Future<void> revisar() async {
    await repo.registrarIncumplidas();
    await recargar();
    final ahora = repo.ahora();
    final vencen = recordatorios.where((r) {
      final m = momentoDe(r);
      return estaActivo(r) && m.isAfter(_revisadoHasta) && !m.isAfter(ahora);
    }).toList();
    _revisadoHasta = ahora;
    for (final r in vencen) {
      sonando.removeWhere((s) => s.id == r.id);
      sonando.add(r);
      if (!avisos.programables) await avisos.mostrar(_aviso(r, momentoDe(r)));
    }
    notifyListeners();
  }

  /// Pide permiso y vuelve a programar: antes de darlo no se podía.
  Future<bool> pedirPermiso() async {
    final ok = await avisos.pedirPermiso();
    _programado = '';
    await recargar();
    return ok;
  }

  void descartar(Recordatorio r) {
    sonando.removeWhere((s) => s.id == r.id);
    notifyListeners();
  }

  Categoria? categoria(String? id) {
    for (final c in categorias) {
      if (c.id == id) return c;
    }
    return null;
  }

  @override
  void dispose() {
    _reloj?.cancel();
    _cambios?.cancel();
    super.dispose();
  }
}

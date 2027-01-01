import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../dominio/fechas.dart';
import '../dominio/repeticion.dart';
import 'db.dart';

const _uuid = Uuid();
const diasPapelera = 30;
const maxAdjunto = 5 * 1024 * 1024;

TipoRepeticion tipoDe(Recordatorio r) =>
    TipoRepeticion.values.asNameMap()[r.repTipo] ?? TipoRepeticion.ninguna;

Set<int> diasDe(Recordatorio r) =>
    r.repDias.split(',').map(int.tryParse).whereType<int>().toSet();

/// Momento en que debe sonar (considera lo pospuesto).
DateTime momentoDe(Recordatorio r) => r.pospuestoHasta != null
    ? DateTime.fromMillisecondsSinceEpoch(r.pospuestoHasta!, isUtc: true)
    : instante(r.fecha, r.zona);

bool estaActivo(Recordatorio r) =>
    r.borrado == null && (r.estado == 'pendiente' || r.estado == 'pospuesto');

class DatosRecordatorio {
  DatosRecordatorio({
    required this.titulo,
    required this.fecha,
    required this.zona,
    this.descripcion = '',
    this.prioridad = 1,
    this.urgente = false,
    this.tipo = TipoRepeticion.ninguna,
    this.intervalo = 1,
    this.dias = const {},
    this.categoriaId,
    this.listaId,
    this.subtareas = const [],
    this.etiquetas = const [],
  });

  String titulo, descripcion, fecha, zona;
  int prioridad, intervalo;
  bool urgente;
  TipoRepeticion tipo;
  Set<int> dias;
  String? categoriaId, listaId;
  List<(String, bool)> subtareas;
  List<String> etiquetas;
}

class Repositorio {
  Repositorio(this.db, {DateTime Function()? ahora})
    : ahora = ahora ?? (() => DateTime.now().toUtc());

  final BaseDatos db;
  final DateTime Function() ahora;

  int get _ts => ahora().millisecondsSinceEpoch;

  Future<void> iniciar() async {
    final hay = await db.select(db.categorias).get();
    if (hay.isEmpty && await ajuste('sembrado') == null) {
      await guardarCategoria(
        nombre: 'Salud',
        color: 0xFF7A8B6F,
        icono: 'salud',
      );
      await guardarCategoria(
        nombre: 'Trabajo',
        color: 0xFF2F4858,
        icono: 'trabajo',
      );
      await guardarCategoria(nombre: 'Casa', color: 0xFFA65E3A, icono: 'casa');
      await guardarAjuste('sembrado', '1');
    }
    await vaciarPapeleraVencida();
  }

  // Ajustes

  Future<String?> ajuste(String clave) async => (await (db.select(
    db.ajustes,
  )..where((t) => t.clave.equals(clave))).getSingleOrNull())?.valor;

  Future<void> guardarAjuste(String clave, String valor) => db
      .into(db.ajustes)
      .insertOnConflictUpdate(Ajuste(clave: clave, valor: valor));

  // Recordatorios

  Future<Recordatorio> uno(String id) =>
      (db.select(db.recordatorios)..where((t) => t.id.equals(id))).getSingle();

  Future<String> guardar(DatosRecordatorio d, {String? id}) {
    if (d.titulo.trim().isEmpty) throw ArgumentError('Falta el título');
    if (d.tipo == TipoRepeticion.diasSemana && d.dias.isEmpty) {
      throw ArgumentError('Elige al menos un día de la semana');
    }
    return db.transaction(() async {
      final previo = id == null ? null : await uno(id);
      final rid = id ?? _uuid.v4();
      final cambioFecha =
          previo == null || previo.fecha != d.fecha || previo.zona != d.zona;
      await db
          .into(db.recordatorios)
          .insertOnConflictUpdate(
            RecordatoriosCompanion.insert(
              id: rid,
              actualizado: _ts,
              titulo: d.titulo.trim(),
              descripcion: Value(d.descripcion.trim()),
              fecha: d.fecha,
              inicio: cambioFecha ? d.fecha : previo.inicio,
              zona: d.zona,
              prioridad: Value(d.prioridad),
              urgente: Value(d.urgente),
              repTipo: Value(d.tipo.name),
              repIntervalo: Value(d.intervalo),
              repDias: Value((d.dias.toList()..sort()).join(',')),
              categoriaId: Value(d.categoriaId),
              listaId: Value(d.listaId),
              estado: Value(cambioFecha ? 'pendiente' : previo.estado),
              pospuestoHasta: Value(cambioFecha ? null : previo.pospuestoHasta),
              orden: Value(previo?.orden ?? _ts ~/ 1000),
            ),
          );
      await (db.delete(
        db.subtareas,
      )..where((t) => t.recordatorioId.equals(rid))).go();
      for (var i = 0; i < d.subtareas.length; i++) {
        final (texto, hecha) = d.subtareas[i];
        await db
            .into(db.subtareas)
            .insert(
              SubtareasCompanion.insert(
                id: _uuid.v4(),
                actualizado: _ts,
                recordatorioId: rid,
                texto: texto,
                hecha: Value(hecha),
                orden: Value(i),
              ),
            );
      }
      await _ponerEtiquetas(rid, d.etiquetas);
      return rid;
    });
  }

  Future<void> _ponerEtiquetas(String rid, List<String> nombres) async {
    await (db.delete(
      db.etiquetasDeRecordatorio,
    )..where((t) => t.recordatorioId.equals(rid))).go();
    final todas = await db.select(db.etiquetas).get();
    final porNombre = {for (final e in todas) e.nombre.toLowerCase(): e.id};
    final puestas = <String>{};
    for (final n in nombres.map((n) => n.trim()).where((n) => n.isNotEmpty)) {
      final clave = n.toLowerCase();
      var eid = porNombre[clave];
      if (eid == null) {
        eid = porNombre[clave] = _uuid.v4();
        await db
            .into(db.etiquetas)
            .insert(
              EtiquetasCompanion.insert(id: eid, actualizado: _ts, nombre: n),
            );
      }
      if (!puestas.add(eid)) continue;
      await db
          .into(db.etiquetasDeRecordatorio)
          .insert(
            EtiquetasDeRecordatorioCompanion.insert(
              id: _uuid.v4(),
              actualizado: _ts,
              recordatorioId: rid,
              etiquetaId: eid,
            ),
          );
    }
  }

  Future<void> _cambiar(String id, RecordatoriosCompanion c) => (db.update(
    db.recordatorios,
  )..where((t) => t.id.equals(id))).write(c.copyWith(actualizado: Value(_ts)));

  Future<void> _anotar(String rid, String fecha, String resultado) => db
      .into(db.ocurrencias)
      .insert(
        OcurrenciasCompanion.insert(
          id: _uuid.v4(),
          actualizado: _ts,
          recordatorioId: rid,
          fecha: fecha,
          resultado: resultado,
        ),
      );

  String? _siguiente(Recordatorio r, String desde) => siguienteFecha(
    tipo: tipoDe(r),
    actual: desde,
    inicio: r.inicio,
    intervalo: r.repIntervalo,
    dias: diasDe(r),
  );

  /// Completa la ocurrencia actual. Si se repite, pasa a la siguiente.
  Future<void> completar(String id) => db.transaction(() async {
    final r = await uno(id);
    if (!estaActivo(r)) return;
    await _anotar(id, r.fecha, 'completada');
    final sig = _siguiente(r, r.fecha);
    await _cambiar(
      id,
      RecordatoriosCompanion(
        fecha: Value(sig ?? r.fecha),
        estado: Value(sig == null ? 'completado' : 'pendiente'),
        pospuestoHasta: const Value(null),
      ),
    );
    if (sig != null) {
      await (db.update(
        db.subtareas,
      )..where((t) => t.recordatorioId.equals(id))).write(
        SubtareasCompanion(hecha: const Value(false), actualizado: Value(_ts)),
      );
    }
  });

  /// Anota como incumplidas las repeticiones cuya siguiente fecha ya llegó.
  Future<void> registrarIncumplidas() => db.transaction(() async {
    final todos = await db.select(db.recordatorios).get();
    for (final r in todos.where(estaActivo)) {
      var fecha = r.fecha;
      var sig = _siguiente(r, fecha);
      var cambios = 0;
      while (sig != null && !instante(sig, r.zona).isAfter(ahora())) {
        await _anotar(r.id, fecha, 'incumplida');
        fecha = sig;
        sig = _siguiente(r, fecha);
        if (++cambios >= 400) break;
      }
      if (cambios > 0) {
        await _cambiar(
          r.id,
          RecordatoriosCompanion(
            fecha: Value(fecha),
            estado: const Value('pendiente'),
            pospuestoHasta: const Value(null),
          ),
        );
      }
    }
  });

  Future<void> posponer(String id, DateTime hasta) => _cambiar(
    id,
    RecordatoriosCompanion(
      estado: const Value('pospuesto'),
      pospuestoHasta: Value(hasta.toUtc().millisecondsSinceEpoch),
    ),
  );

  Future<void> cambiarEstado(String id, String estado) => _cambiar(
    id,
    RecordatoriosCompanion(
      estado: Value(estado),
      pospuestoHasta: const Value(null),
    ),
  );

  Future<void> reordenar(List<String> ids) => db.transaction(() async {
    for (var i = 0; i < ids.length; i++) {
      await _cambiar(ids[i], RecordatoriosCompanion(orden: Value(i)));
    }
  });

  Future<void> marcarSubtarea(String id, bool hecha) =>
      (db.update(db.subtareas)..where((t) => t.id.equals(id))).write(
        SubtareasCompanion(hecha: Value(hecha), actualizado: Value(_ts)),
      );

  Future<String> duplicar(String id) => db.transaction(() async {
    final r = await uno(id);
    final subs =
        await (db.select(db.subtareas)
              ..where((t) => t.recordatorioId.equals(id))
              ..orderBy([(t) => OrderingTerm(expression: t.orden)]))
            .get();
    final marcas = await (db.select(
      db.etiquetasDeRecordatorio,
    )..where((t) => t.recordatorioId.equals(id))).get();
    final nombres = {
      for (final e in await db.select(db.etiquetas).get()) e.id: e.nombre,
    };
    final nuevo = await guardar(
      DatosRecordatorio(
        titulo: '${r.titulo} (copia)',
        descripcion: r.descripcion,
        fecha: r.fecha,
        zona: r.zona,
        prioridad: r.prioridad,
        urgente: r.urgente,
        tipo: tipoDe(r),
        intervalo: r.repIntervalo,
        dias: diasDe(r),
        categoriaId: r.categoriaId,
        listaId: r.listaId,
        subtareas: [for (final s in subs) (s.texto, false)],
        etiquetas: [for (final m in marcas) ?nombres[m.etiquetaId]],
      ),
    );
    final adj = await (db.select(
      db.adjuntos,
    )..where((t) => t.recordatorioId.equals(id))).get();
    for (final a in adj) {
      await adjuntar(nuevo, a.nombre, a.contenido);
    }
    return nuevo;
  });

  Future<void> adjuntar(String rid, String nombre, Uint8List contenido) {
    if (contenido.length > maxAdjunto) {
      throw ArgumentError('El archivo supera 5 MB');
    }
    return db
        .into(db.adjuntos)
        .insert(
          AdjuntosCompanion.insert(
            id: _uuid.v4(),
            actualizado: _ts,
            recordatorioId: rid,
            nombre: nombre,
            contenido: contenido,
          ),
        );
  }

  Future<void> quitarAdjunto(String id) =>
      (db.delete(db.adjuntos)..where((t) => t.id.equals(id))).go();

  // Papelera

  Future<void> aPapelera(String id) =>
      _cambiar(id, RecordatoriosCompanion(borrado: Value(_ts)));

  Future<void> restaurar(String id) =>
      _cambiar(id, const RecordatoriosCompanion(borrado: Value(null)));

  Future<void> eliminarDefinitivo(String id) => db.transaction(() async {
    await (db.delete(
      db.subtareas,
    )..where((t) => t.recordatorioId.equals(id))).go();
    await (db.delete(
      db.adjuntos,
    )..where((t) => t.recordatorioId.equals(id))).go();
    await (db.delete(
      db.ocurrencias,
    )..where((t) => t.recordatorioId.equals(id))).go();
    await (db.delete(
      db.etiquetasDeRecordatorio,
    )..where((t) => t.recordatorioId.equals(id))).go();
    await (db.delete(db.recordatorios)..where((t) => t.id.equals(id))).go();
  });

  Future<void> vaciarPapeleraVencida() async {
    final limite = _ts - const Duration(days: diasPapelera).inMilliseconds;
    final viejos = await (db.select(
      db.recordatorios,
    )..where((t) => t.borrado.isSmallerThanValue(limite))).get();
    for (final r in viejos) {
      await eliminarDefinitivo(r.id);
    }
  }

  // Categorías y listas

  Future<void> guardarCategoria({
    String? id,
    required String nombre,
    required int color,
    required String icono,
  }) => db
      .into(db.categorias)
      .insertOnConflictUpdate(
        CategoriasCompanion.insert(
          id: id ?? _uuid.v4(),
          actualizado: _ts,
          nombre: nombre.trim(),
          color: color,
          icono: icono,
        ),
      );

  Future<void> quitarCategoria(String id) => db.transaction(() async {
    await (db.update(db.recordatorios)..where((t) => t.categoriaId.equals(id)))
        .write(const RecordatoriosCompanion(categoriaId: Value(null)));
    await (db.delete(db.categorias)..where((t) => t.id.equals(id))).go();
  });

  Future<String> guardarLista(String nombre, {String? id}) async {
    final lid = id ?? _uuid.v4();
    await db
        .into(db.listas)
        .insertOnConflictUpdate(
          ListasCompanion.insert(
            id: lid,
            actualizado: _ts,
            nombre: nombre.trim(),
          ),
        );
    return lid;
  }

  Future<void> quitarLista(String id) => db.transaction(() async {
    await (db.update(db.recordatorios)..where((t) => t.listaId.equals(id)))
        .write(const RecordatoriosCompanion(listaId: Value(null)));
    await (db.delete(db.listas)..where((t) => t.id.equals(id))).go();
  });

  /// Crea o renombra una etiqueta. Al crear, si ya existe devuelve esa.
  /// Devuelve el nombre que queda guardado.
  Future<String> guardarEtiqueta(String nombre, {String? id}) async {
    final n = nombre.trim();
    if (n.isEmpty || n.contains(',')) {
      throw ArgumentError('Escribe un nombre sin comas');
    }
    final igual = (await db.select(db.etiquetas).get())
        .where((e) => e.nombre.toLowerCase() == n.toLowerCase() && e.id != id)
        .firstOrNull;
    if (igual != null) {
      if (id != null) throw ArgumentError('Ya existe esa etiqueta');
      return igual.nombre;
    }
    await db
        .into(db.etiquetas)
        .insertOnConflictUpdate(
          EtiquetasCompanion.insert(
            id: id ?? _uuid.v4(),
            actualizado: _ts,
            nombre: n,
          ),
        );
    return n;
  }

  // Borrar todo y copia de seguridad

  Future<void> borrarTodo() => db.transaction(() async {
    for (final t in db.allTables) {
      await db.delete(t).go();
    }
  });

  Future<String> crearCopia() async {
    final tablas = <String, Object>{};
    for (final t in db.allTables) {
      final filas = await db
          .customSelect('SELECT * FROM ${t.actualTableName}')
          .get();
      tablas[t.actualTableName] = [
        for (final f in filas)
          f.data.map(
            (k, v) =>
                MapEntry(k, v is Uint8List ? {'base64': base64Encode(v)} : v),
          ),
      ];
    }
    return jsonEncode({'app': 'recordatorio', 'version': 1, 'tablas': tablas});
  }

  /// Reemplaza todo por el contenido de la copia. Si falla, no cambia nada.
  Future<void> restaurarCopia(String texto) async {
    final copia = jsonDecode(texto);
    if (copia is! Map ||
        copia['app'] != 'recordatorio' ||
        copia['version'] != 1) {
      throw const FormatException('No es una copia de esta app');
    }
    final tablas = copia['tablas'] as Map;
    await db.transaction(() async {
      await borrarTodo();
      for (final t in db.allTables) {
        // Solo se aceptan columnas que existen en la base.
        final columnas = t.$columns.map((c) => c.$name).toSet();
        for (final fila in (tablas[t.actualTableName] as List? ?? [])) {
          final m = (fila as Map).cast<String, Object?>();
          final claves = m.keys.where(columnas.contains).toList();
          final valores = [
            for (final k in claves)
              m[k] is Map
                  ? base64Decode((m[k] as Map)['base64'] as String)
                  : m[k],
          ];
          await db.customStatement(
            'INSERT INTO ${t.actualTableName} (${claves.join(',')}) '
            'VALUES (${List.filled(claves.length, '?').join(',')})',
            valores,
          );
        }
      }
    });
    db.markTablesUpdated(db.allTables);
  }
}

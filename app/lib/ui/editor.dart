import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timezone/timezone.dart' as tz;

import '../datos/db.dart';
import '../datos/repositorio.dart';
import '../dominio/fechas.dart';
import '../dominio/repeticion.dart';
import '../dominio/sugerencias.dart';
import '../servicios/almacen.dart';
import 'comunes.dart';
import 'tema.dart';

Future<void> abrirEditor(
  BuildContext context,
  Almacen a, {
  Recordatorio? r,
  String? listaId,
  DateTime? dia,
}) => Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => Editor(a, r: r, listaId: listaId, dia: dia),
  ),
);

class Editor extends StatefulWidget {
  const Editor(this.almacen, {super.key, this.r, this.listaId, this.dia});

  final Almacen almacen;
  final Recordatorio? r;
  final String? listaId;
  final DateTime? dia;

  @override
  State<Editor> createState() => _EditorState();
}

class _EditorState extends State<Editor> {
  late final DatosRecordatorio d;
  late final TextEditingController titulo, descripcion, intervalo;
  final subtarea = TextEditingController();
  List<Adjunto> adjuntos = [];
  final nuevos = <(String, Uint8List)>[];
  final quitados = <String>[];
  bool guardando = false;

  Almacen get a => widget.almacen;

  @override
  void initState() {
    super.initState();
    final r = widget.r;
    // Por defecto, la próxima hora en punto.
    final local = tz.TZDateTime.now(tz.getLocation(a.zona));
    final base = widget.dia ?? DateTime(local.year, local.month, local.day);
    final hora = widget.dia != null ? 9 : local.hour + 1;
    d = r == null
        ? DatosRecordatorio(
            titulo: '',
            fecha: aTexto(DateTime.utc(base.year, base.month, base.day, hora)),
            zona: a.zona,
            listaId: widget.listaId,
          )
        : DatosRecordatorio(
            titulo: r.titulo,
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
            subtareas: [
              for (final s in a.subtareas.where(
                (s) => s.recordatorioId == r.id,
              ))
                (s.texto, s.hecha),
            ],
            etiquetas: [...?a.etiquetas[r.id]],
          );
    titulo = TextEditingController(text: d.titulo);
    descripcion = TextEditingController(text: d.descripcion);
    intervalo = TextEditingController(
      text: '${d.intervalo < 2 ? 2 : d.intervalo}',
    );
    if (r != null) _leerAdjuntos(r.id);
  }

  Future<void> _leerAdjuntos(String id) async {
    final l = await (a.db.select(
      a.db.adjuntos,
    )..where((t) => t.recordatorioId.equals(id))).get();
    if (mounted) setState(() => adjuntos = l);
  }

  @override
  void dispose() {
    for (final c in [titulo, descripcion, intervalo, subtarea]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final f = deTexto(d.fecha);
    final nueva = await showDatePicker(
      context: context,
      initialDate: DateTime(f.year, f.month, f.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (nueva == null) return;
    setState(
      () => d.fecha = aTexto(
        DateTime.utc(nueva.year, nueva.month, nueva.day, f.hour, f.minute),
      ),
    );
  }

  Future<void> _elegirHora() async {
    final f = deTexto(d.fecha);
    final h = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: f.hour, minute: f.minute),
      builder: (c, hijo) => MediaQuery(
        data: MediaQuery.of(c).copyWith(alwaysUse24HourFormat: true),
        child: hijo!,
      ),
    );
    if (h == null) return;
    setState(
      () => d.fecha = aTexto(
        DateTime.utc(f.year, f.month, f.day, h.hour, h.minute),
      ),
    );
  }

  Future<void> _adjuntar() async {
    final f = await FilePicker.pickFile();
    if (f == null) return;
    final bytes = await f.readAsBytes();
    if (!mounted) return;
    if (bytes.length > maxAdjunto) {
      mensaje(context, 'El archivo supera 5 MB');
      return;
    }
    setState(() => nuevos.add((f.name, bytes)));
  }

  void _agregarSubtarea() {
    final t = subtarea.text.trim();
    if (t.isEmpty) return;
    setState(() => d.subtareas = [...d.subtareas, (t, false)]);
    subtarea.clear();
  }

  Future<void> _guardar() async {
    if (guardando) return;
    _agregarSubtarea();
    d.titulo = titulo.text;
    d.descripcion = descripcion.text;
    d.intervalo = int.tryParse(intervalo.text) ?? 1;
    if (d.titulo.trim().isEmpty) {
      mensaje(context, 'Escribe un título');
      return;
    }
    if (d.tipo == TipoRepeticion.diasSemana && d.dias.isEmpty) {
      mensaje(context, 'Elige al menos un día de la semana');
      return;
    }
    setState(() => guardando = true);
    final id = await a.repo.guardar(d, id: widget.r?.id);
    for (final q in quitados) {
      await a.repo.quitarAdjunto(q);
    }
    for (final (nombre, bytes) in nuevos) {
      await a.repo.adjuntar(id, nombre, bytes);
    }
    // El permiso se pide la primera vez que hace falta.
    await a.pedirPermiso();
    if (mounted) Navigator.pop(context);
  }

  /// Pide un nombre, guarda y refresca las opciones.
  Future<void> _conNombre(
    String titulo,
    String inicial,
    Future<void> Function(String) guardar,
  ) async {
    final n = await pedirTexto(context, titulo, inicial: inicial);
    if (n == null || n.isEmpty) return;
    try {
      await guardar(n);
    } on ArgumentError catch (e) {
      if (mounted) mensaje(context, '${e.message}');
      return;
    }
    await a.recargar();
    if (mounted) setState(() {});
  }

  Widget _comboLista() {
    final actual = a.listas.where((l) => l.id == d.listaId).firstOrNull;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: DropdownButtonFormField<String?>(
            key: ValueKey('lista-${actual?.id}-${actual?.nombre}'),
            initialValue: actual?.id,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Lista',
              helperText: 'Junta las tareas de un mismo plan. Ej.: Viaje a Cusco, Mudanza',
              helperMaxLines: 3,
            ),
            items: [
              const DropdownMenuItem(value: null, child: Text('Sin lista')),
              for (final l in a.listas)
                DropdownMenuItem(value: l.id, child: Text(l.nombre)),
            ],
            onChanged: (v) => setState(() => d.listaId = v),
          ),
        ),
        IconButton(
          tooltip: 'Agregar lista',
          icon: const Icon(Icons.add_circle, color: azul),
          onPressed: () => _conNombre('Nueva lista', '', (n) async {
            d.listaId = await a.repo.guardarLista(n);
          }),
        ),
        IconButton(
          tooltip: 'Editar lista',
          icon: const Icon(Icons.edit),
          color: acento,
          onPressed: actual == null
              ? null
              : () => _conNombre(
                  'Editar lista',
                  actual.nombre,
                  (n) => a.repo.guardarLista(n, id: actual.id),
                ),
        ),
      ],
    );
  }

  bool _puesta(String nombre) =>
      d.etiquetas.any((e) => e.toLowerCase() == nombre.toLowerCase());

  void _marcar(String nombre, bool si) => setState(() {
    d.etiquetas = [
      for (final e in d.etiquetas)
        if (e.toLowerCase() != nombre.toLowerCase()) e,
      if (si) nombre,
    ];
  });

  Widget _comboEtiquetas() => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: MenuAnchor(
          crossAxisUnconstrained: false,
          menuChildren: [
            if (a.todasEtiquetas.isEmpty)
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text('Todavía no hay etiquetas.'),
              ),
            for (final e in a.todasEtiquetas)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 220,
                    child: CheckboxMenuButton(
                      value: _puesta(e.nombre),
                      closeOnActivate: false,
                      onChanged: (v) => _marcar(e.nombre, v ?? false),
                      child: Text(e.nombre),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Editar etiqueta ${e.nombre}',
                    icon: const Icon(Icons.edit, size: 18, color: acento),
                    onPressed: () => _conNombre('Editar etiqueta', e.nombre, (
                      n,
                    ) async {
                      final nuevo = await a.repo.guardarEtiqueta(n, id: e.id);
                      if (_puesta(e.nombre)) {
                        _marcar(e.nombre, false);
                        _marcar(nuevo, true);
                      }
                    }),
                  ),
                ],
              ),
          ],
          builder: (context, menu, _) => InkWell(
            onTap: () => menu.isOpen ? menu.close() : menu.open(),
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Etiquetas',
                helperText: 'Palabras para encontrarlo. Varias. Ej.: llamar, banco, mamá',
                helperMaxLines: 3,
                suffixIcon: Icon(Icons.arrow_drop_down),
              ),
              child: d.etiquetas.isEmpty
                  ? const Text('Sin etiquetas')
                  : Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        for (final e in d.etiquetas) Pastilla(e, azul),
                      ],
                    ),
            ),
          ),
        ),
      ),
      IconButton(
        tooltip: 'Agregar etiqueta',
        icon: const Icon(Icons.add_circle, color: azul),
        onPressed: () => _conNombre('Nueva etiqueta', '', (n) async {
          _marcar(await a.repo.guardarEtiqueta(n), true);
        }),
      ),
    ],
  );

  Widget _adjunto(String nombre, Uint8List bytes, VoidCallback quitar) {
    final imagen = RegExp(
      r'\.(png|jpe?g|gif|webp|bmp)$',
      caseSensitive: false,
    ).hasMatch(nombre);
    return ListTile(
      dense: true,
      leading: imagen
          ? Image.memory(
              bytes,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const Icon(Icons.image_outlined),
            )
          : const Icon(Icons.attach_file),
      title: Text(nombre),
      subtitle: Text('${(bytes.length / 1024).ceil()} KB'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Guardar archivo',
            icon: const Icon(Icons.download_outlined),
            onPressed: () =>
                FilePicker.saveFile(fileName: nombre, bytes: bytes),
          ),
          IconButton(
            tooltip: 'Quitar adjunto',
            icon: const Icon(Icons.close),
            onPressed: quitar,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final f = deTexto(d.fecha);
    final zonas = tz.timeZoneDatabase.locations.keys.toList()..sort();
    final sugerida = d.categoriaId == null
        ? sugerirCategoria(titulo.text)
        : null;
    final catSugerida = a.categorias
        .where((c) => c.nombre == sugerida)
        .firstOrNull;
    const salto = SizedBox(height: 14);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.r == null ? 'Nuevo recordatorio' : 'Editar recordatorio',
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: fondo,
                foregroundColor: acento,
              ),
              onPressed: _guardar,
              child: const Text('Guardar'),
            ),
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: 680,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: titulo,
                autofocus: widget.r == null,
                decoration: const InputDecoration(labelText: 'Título'),
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _guardar(),
              ),
              if (catSugerida != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: ActionChip(
                    avatar: const Icon(Icons.auto_awesome_outlined, size: 16),
                    label: Text('Sugerencia: ${catSugerida.nombre}'),
                    onPressed: () =>
                        setState(() => d.categoriaId = catSugerida.id),
                  ),
                ),
              salto,
              TextField(
                controller: descripcion,
                minLines: 2,
                maxLines: 5,
                decoration: const InputDecoration(labelText: 'Descripción'),
              ),
              salto,
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  OutlinedButton.icon(
                    onPressed: _elegirFecha,
                    icon: const Icon(Icons.event),
                    label: Text(fechaLegible(d.fecha).split(',').first),
                  ),
                  OutlinedButton.icon(
                    onPressed: _elegirHora,
                    icon: const Icon(Icons.schedule),
                    label: Text(
                      '${f.hour.toString().padLeft(2, '0')}:${f.minute.toString().padLeft(2, '0')}',
                    ),
                  ),
                ],
              ),
              salto,
              DropdownMenu<String>(
                key: const ValueKey('zona'),
                label: const Text('Zona horaria'),
                initialSelection: d.zona,
                enableFilter: true,
                requestFocusOnTap: true,
                expandedInsets: EdgeInsets.zero,
                menuHeight: 300,
                onSelected: (v) => d.zona = v ?? d.zona,
                dropdownMenuEntries: [
                  for (final z in zonas) DropdownMenuEntry(value: z, label: z),
                ],
              ),
              salto,
              DropdownButtonFormField<int>(
                initialValue: d.prioridad,
                decoration: const InputDecoration(labelText: 'Prioridad'),
                items: [
                  for (final (valor, nombre) in const [
                    (2, 'Alta'),
                    (1, 'Media'),
                    (0, 'Baja'),
                  ])
                    DropdownMenuItem(
                      value: valor,
                      child: Pastilla(nombre, coloresPrioridad[valor]),
                    ),
                ],
                onChanged: (v) => d.prioridad = v ?? 1,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Alarma urgente'),
                subtitle: const Text(
                  'Ignora el horario silencioso de la app. Sonar con el equipo en silencio depende del sistema y no está garantizado.',
                ),
                value: d.urgente,
                onChanged: (v) => setState(() => d.urgente = v),
              ),
              DropdownButtonFormField<TipoRepeticion>(
                initialValue: d.tipo,
                decoration: const InputDecoration(labelText: 'Repetición'),
                items: [
                  for (final t in TipoRepeticion.values)
                    DropdownMenuItem(value: t, child: Text(t.nombre)),
                ],
                onChanged: (v) => setState(() => d.tipo = v ?? d.tipo),
              ),
              if (d.tipo == TipoRepeticion.cadaNDias) ...[
                salto,
                TextField(
                  controller: intervalo,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Cada cuántos días',
                  ),
                ),
              ],
              if (d.tipo == TipoRepeticion.diasSemana) ...[
                salto,
                Wrap(
                  spacing: 6,
                  children: [
                    for (final (i, n) in const [
                      'Lun',
                      'Mar',
                      'Mié',
                      'Jue',
                      'Vie',
                      'Sáb',
                      'Dom',
                    ].indexed)
                      FilterChip(
                        label: Text(n),
                        selected: d.dias.contains(i + 1),
                        onSelected: (v) => setState(
                          () => d.dias = v
                              ? {...d.dias, i + 1}
                              : d.dias.difference({i + 1}),
                        ),
                      ),
                  ],
                ),
              ],
              salto,
              DropdownButtonFormField<String?>(
                key: ValueKey('cat-${d.categoriaId}'),
                initialValue: d.categoriaId,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  helperText: 'El área a la que pertenece. Solo una. Ej.: Salud, Trabajo, Casa',
                  helperMaxLines: 3,
                ),
                items: [
                  const DropdownMenuItem(
                    value: null,
                    child: Text('Sin categoría'),
                  ),
                  for (final c in a.categorias)
                    DropdownMenuItem(value: c.id, child: Text(c.nombre)),
                ],
                onChanged: (v) => setState(() => d.categoriaId = v),
              ),
              salto,
              _comboLista(),
              salto,
              _comboEtiquetas(),
              salto,
              const Text('Subtareas'),
              for (final (i, (texto, hecha)) in d.subtareas.indexed)
                Row(
                  children: [
                    Checkbox(
                      value: hecha,
                      semanticLabel: texto,
                      onChanged: (v) =>
                          setState(() => d.subtareas[i] = (texto, v ?? false)),
                    ),
                    Expanded(child: Text(texto)),
                    IconButton(
                      tooltip: 'Quitar subtarea',
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(
                        () => d.subtareas = [...d.subtareas]..removeAt(i),
                      ),
                    ),
                  ],
                ),
              TextField(
                controller: subtarea,
                decoration: InputDecoration(
                  labelText: 'Nueva subtarea',
                  suffixIcon: IconButton(
                    tooltip: 'Agregar subtarea',
                    icon: const Icon(Icons.add),
                    onPressed: _agregarSubtarea,
                  ),
                ),
                onSubmitted: (_) => _agregarSubtarea(),
              ),
              salto,
              const Text('Adjuntos (hasta 5 MB cada uno)'),
              for (final x in adjuntos.where((x) => !quitados.contains(x.id)))
                _adjunto(
                  x.nombre,
                  x.contenido,
                  () => setState(() => quitados.add(x.id)),
                ),
              for (final n in nuevos)
                _adjunto(n.$1, n.$2, () => setState(() => nuevos.remove(n))),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _adjuntar,
                  icon: const Icon(Icons.attach_file),
                  label: const Text('Adjuntar archivo o imagen'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../datos/db.dart';
import '../datos/repositorio.dart';
import '../dominio/fechas.dart';
import '../dominio/repeticion.dart';
import '../servicios/almacen.dart';
import 'editor.dart';
import 'tema.dart';

String fechaLegible(String fecha) =>
    DateFormat("EEE d 'de' MMM yyyy, HH:mm", 'es').format(deTexto(fecha));

void mensaje(BuildContext context, String texto) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));

Future<String?> pedirTexto(
  BuildContext context,
  String titulo, {
  String inicial = '',
}) async {
  final control = TextEditingController(text: inicial);
  return showDialog<String>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(titulo),
      content: TextField(
        controller: control,
        autofocus: true,
        onSubmitted: (v) => Navigator.pop(c, v.trim()),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, control.text.trim()),
          child: const Text('Guardar'),
        ),
      ],
    ),
  );
}

Future<bool> confirmar(
  BuildContext context,
  String pregunta,
  String accion,
) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        content: Text(pregunta),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(accion),
          ),
        ],
      ),
    ) ??
    false;

Future<void> posponer(Almacen a, Recordatorio r, String cuanto) async {
  final ahora = a.repo.ahora();
  final DateTime hasta;
  if (cuanto == '5m') {
    hasta = ahora.add(const Duration(minutes: 5));
  } else if (cuanto == '1h') {
    hasta = ahora.add(const Duration(hours: 1));
  } else {
    // Mañana a la misma hora, en la zona del recordatorio.
    final manana = deTexto(r.fecha);
    final hoy = ahora.toLocal();
    hasta = instante(
      aTexto(
        DateTime.utc(
          hoy.year,
          hoy.month,
          hoy.day + 1,
          manana.hour,
          manana.minute,
        ),
      ),
      r.zona,
    );
  }
  await a.repo.posponer(r.id, hasta);
}

class Tarjeta extends StatelessWidget {
  const Tarjeta(this.almacen, this.r, {super.key, this.arrastrar});

  final Almacen almacen;
  final Recordatorio r;
  final Widget? arrastrar;

  Future<void> _accion(BuildContext context, String v) async {
    final repo = almacen.repo;
    switch (v) {
      case '5m' || '1h' || 'manana':
        await posponer(almacen, r, v);
      case 'editar':
        await abrirEditor(context, almacen, r: r);
      case 'duplicar':
        await repo.duplicar(r.id);
      case 'archivar':
        await repo.cambiarEstado(r.id, 'archivado');
      case 'reactivar':
        await repo.cambiarEstado(r.id, 'pendiente');
      case 'historial':
        _historial(context);
      case 'eliminar':
        await repo.aPapelera(r.id);
        if (context.mounted) mensaje(context, 'Enviado a la papelera');
    }
  }

  void _historial(BuildContext context) {
    final filas =
        almacen.ocurrencias.where((o) => o.recordatorioId == r.id).toList()
          ..sort((a, b) => b.fecha.compareTo(a.fecha));
    showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Historial'),
        content: SizedBox(
          width: 360,
          child: filas.isEmpty
              ? const Text('Todavía no hay registros.')
              : ListView(
                  shrinkWrap: true,
                  children: [
                    for (final o in filas)
                      ListTile(
                        dense: true,
                        title: Text(fechaLegible(o.fecha)),
                        trailing: Text(o.resultado),
                      ),
                  ],
                ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cat = almacen.categoria(r.categoriaId);
    final activo = estaActivo(r);
    final vencido = activo && momentoDe(r).isBefore(almacen.repo.ahora());
    final subs = almacen.subtareas
        .where((s) => s.recordatorioId == r.id)
        .toList();
    final falladas = almacen.ocurrencias
        .where((o) => o.recordatorioId == r.id && o.resultado == 'incumplida')
        .length;
    final textos = Theme.of(context).textTheme;
    final detalles = [
      fechaLegible(r.fecha),
      if (r.zona != almacen.zona) r.zona,
      if (vencido) 'vencido',
      if (r.estado == 'pospuesto')
        'pospuesto hasta ${DateFormat('d MMM HH:mm', 'es').format(momentoDe(r).toLocal())}',
      if (!activo) r.estado,
    ].join(' · ');
    final color = cat != null
        ? Color(cat.color)
        : coloresPrioridad[r.prioridad];
    final extras = [
      if (tipoDe(r) != TipoRepeticion.ninguna) tipoDe(r).nombre,
      for (final e in almacen.etiquetas[r.id] ?? const <String>[]) '#$e',
      if (falladas > 0) 'Incumplidas: $falladas',
    ].join(' · ');

    return Card(
      clipBehavior: Clip.antiAlias,
      color: claro(color, .09),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          ListTile(
            onTap: () => abrirEditor(context, almacen, r: r),
            leading: Checkbox(
              value: r.estado == 'completado',
              semanticLabel: 'Completar ${r.titulo}',
              onChanged: (v) => v == true
                  ? almacen.repo.completar(r.id)
                  : almacen.repo.cambiarEstado(r.id, 'pendiente'),
            ),
            title: Row(
              children: [
                if (cat != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Icon(
                      iconosCategoria[cat.icono] ?? Icons.label_outline,
                      size: 18,
                      color: Color(cat.color),
                      semanticLabel: cat.nombre,
                    ),
                  ),
                if (r.urgente)
                  const Padding(
                    padding: EdgeInsets.only(right: 6),
                    child: Icon(
                      Icons.alarm,
                      size: 18,
                      color: acento,
                      semanticLabel: 'Urgente',
                    ),
                  ),
                Expanded(child: Text(r.titulo)),
              ],
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  detalles,
                  style: textos.bodyMedium?.copyWith(
                    color: vencido ? acento : secundario,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      Pastilla(
                        'Prioridad ${const ['baja', 'media', 'alta'][r.prioridad]}',
                        coloresPrioridad[r.prioridad],
                      ),
                      if (cat != null) Pastilla(cat.nombre, Color(cat.color)),
                    ],
                  ),
                ),
                if (extras.isNotEmpty) Text(extras, style: textos.bodySmall),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PopupMenuButton<String>(
                  tooltip: 'Más acciones',
                  onSelected: (v) => _accion(context, v),
                  itemBuilder: (_) => [
                    if (activo) ...const [
                      PopupMenuItem(
                        value: '5m',
                        child: Text('Posponer 5 minutos'),
                      ),
                      PopupMenuItem(
                        value: '1h',
                        child: Text('Posponer 1 hora'),
                      ),
                      PopupMenuItem(
                        value: 'manana',
                        child: Text('Posponer a mañana'),
                      ),
                      PopupMenuDivider(),
                    ],
                    const PopupMenuItem(value: 'editar', child: Text('Editar')),
                    const PopupMenuItem(
                      value: 'duplicar',
                      child: Text('Duplicar'),
                    ),
                    const PopupMenuItem(
                      value: 'historial',
                      child: Text('Historial'),
                    ),
                    activo
                        ? const PopupMenuItem(
                            value: 'archivar',
                            child: Text('Archivar'),
                          )
                        : const PopupMenuItem(
                            value: 'reactivar',
                            child: Text('Reactivar'),
                          ),
                    const PopupMenuItem(
                      value: 'eliminar',
                      child: Text('Eliminar'),
                    ),
                  ],
                ),
                ?arrastrar,
              ],
            ),
          ),
          for (final s in subs)
            Padding(
              padding: const EdgeInsets.only(left: 48),
              child: CheckboxListTile(
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                value: s.hecha,
                title: Text(s.texto),
                onChanged: (v) => almacen.repo.marcarSubtarea(s.id, v ?? false),
              ),
            ),
        ],
      ),
    );
  }
}

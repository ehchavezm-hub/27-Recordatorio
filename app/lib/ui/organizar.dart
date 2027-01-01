import 'package:material_ui/material_ui.dart';

import '../datos/db.dart';
import '../datos/repositorio.dart';
import '../dominio/fechas.dart';
import '../servicios/almacen.dart';
import 'comunes.dart';
import 'editor.dart';
import 'tema.dart';
import 'vistas.dart';

const plantillas = <String, List<String>>{
  'Viaje': [
    'Revisar documentos',
    'Comprar pasajes',
    'Reservar alojamiento',
    'Hacer maleta',
  ],
  'Mudanza': [
    'Conseguir cajas',
    'Contratar transporte',
    'Avisar cambio de dirección',
    'Revisar servicios',
  ],
};

class VistaListas extends StatelessWidget {
  const VistaListas(this.a, {super.key});

  final Almacen a;

  Future<void> _plantilla(BuildContext context, String nombre) async {
    final f = await showDatePicker(
      context: context,
      helpText: 'Fecha para las tareas de "$nombre"',
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (f == null || !context.mounted) return;
    final h = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (h == null) return;
    final lista = await a.repo.guardarLista(nombre);
    for (final t in plantillas[nombre]!) {
      await a.repo.guardar(
        DatosRecordatorio(
          titulo: t,
          fecha: aTexto(DateTime.utc(f.year, f.month, f.day, h.hour, h.minute)),
          zona: a.zona,
          listaId: lista,
        ),
      );
    }
    if (context.mounted) mensaje(context, 'Lista "$nombre" creada');
  }

  Future<void> _categoria(BuildContext context, [Categoria? c]) async {
    final nombre = TextEditingController(text: c?.nombre);
    var color = c?.color ?? azul.toARGB32();
    var icono = c?.icono ?? 'otro';
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => AlertDialog(
          title: Text(c == null ? 'Nueva categoría' : 'Editar categoría'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nombre,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Nombre'),
              ),
              const SizedBox(height: 12),
              Wrap(
                children: [
                  for (final (i, x) in coloresCategoria.indexed)
                    IconButton(
                      tooltip: 'Color ${i + 1}',
                      onPressed: () => set(() => color = x.toARGB32()),
                      icon: Icon(
                        color == x.toARGB32()
                            ? Icons.check_circle
                            : Icons.circle,
                        color: x,
                      ),
                    ),
                ],
              ),
              Wrap(
                children: [
                  for (final e in iconosCategoria.entries)
                    IconButton(
                      tooltip: 'Icono ${e.key}',
                      isSelected: icono == e.key,
                      style: IconButton.styleFrom(
                        backgroundColor: icono == e.key ? suave : null,
                        side: icono == e.key
                            ? const BorderSide(color: acento)
                            : null,
                      ),
                      onPressed: () => set(() => icono = e.key),
                      icon: Icon(e.value),
                    ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
    if (ok == true && nombre.text.trim().isNotEmpty) {
      await a.repo.guardarCategoria(
        id: c?.id,
        nombre: nombre.text,
        color: color,
        icono: icono,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final titulo = Theme.of(context).textTheme.titleLarge;
    return columna([
      Text('Listas', style: titulo),
      for (final l in a.listas)
        Card(
          color: claro(azul),
          child: ListTile(
            leading: const Icon(Icons.list_alt, color: azul),
            title: Text(l.nombre),
            subtitle: Text(
              '${a.recordatorios.where((r) => r.listaId == l.id).length} recordatorios',
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetalleLista(a, l.id)),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Cambiar nombre',
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () async {
                    final n = await pedirTexto(
                      context,
                      'Nombre de la lista',
                      inicial: l.nombre,
                    );
                    if (n != null && n.isNotEmpty) {
                      await a.repo.guardarLista(n, id: l.id);
                    }
                  },
                ),
                IconButton(
                  tooltip: 'Quitar lista',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () async {
                    if (await confirmar(
                      context,
                      '¿Quitar la lista "${l.nombre}"? Sus recordatorios se conservan.',
                      'Quitar',
                    )) {
                      await a.repo.quitarLista(l.id);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          FilledButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Nueva lista'),
            onPressed: () async {
              final n = await pedirTexto(context, 'Nombre de la lista');
              if (n != null && n.isNotEmpty) await a.repo.guardarLista(n);
            },
          ),
          for (final p in plantillas.keys)
            OutlinedButton(
              onPressed: () => _plantilla(context, p),
              child: Text('Plantilla: $p'),
            ),
        ],
      ),
      const SizedBox(height: 24),
      Text('Categorías', style: titulo),
      for (final c in a.categorias)
        Card(
          color: claro(Color(c.color)),
          child: ListTile(
            leading: Icon(
              iconosCategoria[c.icono] ?? Icons.label_outline,
              color: Color(c.color),
            ),
            title: Text(c.nombre),
            onTap: () => _categoria(context, c),
            trailing: IconButton(
              tooltip: 'Quitar categoría',
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                if (await confirmar(
                  context,
                  '¿Quitar la categoría "${c.nombre}"?',
                  'Quitar',
                )) {
                  await a.repo.quitarCategoria(c.id);
                }
              },
            ),
          ),
        ),
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: () => _categoria(context),
          icon: const Icon(Icons.add),
          label: const Text('Nueva categoría'),
        ),
      ),
    ]);
  }
}

class DetalleLista extends StatelessWidget {
  const DetalleLista(this.a, this.id, {super.key});

  final Almacen a;
  final String id;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: a,
    builder: (context, _) {
      final lista = a.listas.where((l) => l.id == id).firstOrNull;
      final items = a.recordatorios.where((r) => r.listaId == id).toList()
        ..sort((x, y) => x.orden.compareTo(y.orden));
      return Scaffold(
        appBar: AppBar(title: Text(lista?.nombre ?? 'Lista')),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => abrirEditor(context, a, listaId: id),
          icon: const Icon(Icons.add),
          label: const Text('Agregar'),
        ),
        body: items.isEmpty
            ? Center(child: vacio('Esta lista está vacía.'))
            : Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: 760,
                  child: ReorderableListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
                    buildDefaultDragHandles: false,
                    itemCount: items.length,
                    onReorderItem: (desde, hasta) {
                      final ids = [for (final r in items) r.id];
                      ids.insert(hasta, ids.removeAt(desde));
                      a.repo.reordenar(ids);
                    },
                    itemBuilder: (context, i) => Tarjeta(
                      a,
                      items[i],
                      key: ValueKey(items[i].id),
                      arrastrar: ReorderableDragStartListener(
                        index: i,
                        child: const Padding(
                          padding: EdgeInsets.all(8),
                          child: Icon(
                            Icons.drag_handle,
                            semanticLabel: 'Arrastrar para ordenar',
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
      );
    },
  );
}

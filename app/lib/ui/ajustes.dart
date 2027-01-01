import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timezone/timezone.dart' as tz;

import '../datos/repositorio.dart';
import '../dominio/exportar.dart';
import '../servicios/almacen.dart';
import 'comunes.dart';
import 'vistas.dart';

class VistaPapelera extends StatelessWidget {
  const VistaPapelera(this.a, {super.key});

  final Almacen a;

  @override
  Widget build(BuildContext context) => columna([
    const Text('Lo eliminado se borra para siempre a los $diasPapelera días.'),
    const SizedBox(height: 8),
    if (a.papelera.isEmpty) vacio('La papelera está vacía.'),
    for (final r in a.papelera)
      Card(
        child: ListTile(
          title: Text(r.titulo),
          subtitle: Text(fechaLegible(r.fecha)),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: 'Recuperar',
                icon: const Icon(Icons.restore),
                onPressed: () => a.repo.restaurar(r.id),
              ),
              IconButton(
                tooltip: 'Borrar para siempre',
                icon: const Icon(Icons.delete_forever_outlined),
                onPressed: () async {
                  if (await confirmar(
                    context,
                    '¿Borrar "${r.titulo}" para siempre?',
                    'Borrar',
                  )) {
                    await a.repo.eliminarDefinitivo(r.id);
                  }
                },
              ),
            ],
          ),
        ),
      ),
  ]);
}

class VistaAjustes extends StatelessWidget {
  const VistaAjustes(this.a, {super.key});

  final Almacen a;

  Future<void> _hora(BuildContext context, String clave, int actual) async {
    final h = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: actual ~/ 60, minute: actual % 60),
    );
    if (h != null) {
      await a.repo.guardarAjuste(clave, '${h.hour * 60 + h.minute}');
    }
  }

  Future<void> _guardarArchivo(
    BuildContext context,
    String nombre,
    String texto,
    String mime,
  ) async {
    await FilePicker.saveFile(
      fileName: nombre,
      bytes: Uint8List.fromList(utf8.encode(texto)),
      mimeType: mime,
    );
    // En web el navegador descarga el archivo sin devolver una ruta.
    if (context.mounted) mensaje(context, 'Archivo $nombre generado');
  }

  Future<void> _restaurar(BuildContext context) async {
    final f = await FilePicker.pickFile();
    if (f == null || !context.mounted) return;
    if (!await confirmar(
      context,
      'Restaurar reemplaza todo lo que hay ahora por el contenido de la copia.',
      'Restaurar',
    )) {
      return;
    }
    try {
      await a.repo.restaurarCopia(utf8.decode(await f.readAsBytes()));
      if (context.mounted) mensaje(context, 'Copia restaurada');
    } catch (e) {
      debugPrint('$e');
      if (context.mounted) {
        mensaje(
          context,
          'El archivo no es una copia válida. No se cambió nada.',
        );
      }
    }
  }

  String _hhmm(int m) =>
      '${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final titulo = Theme.of(context).textTheme.titleLarge;
    final zonas = tz.timeZoneDatabase.locations.keys.toList()..sort();
    final categorias = {for (final c in a.categorias) c.id: c.nombre};
    return columna([
      Text('Preferencias', style: titulo),
      const SizedBox(height: 10),
      DropdownMenu<String>(
        label: const Text('Zona horaria general'),
        initialSelection: a.zona,
        enableFilter: true,
        requestFocusOnTap: true,
        expandedInsets: EdgeInsets.zero,
        menuHeight: 300,
        onSelected: (v) {
          if (v != null) a.repo.guardarAjuste('zona', v);
        },
        dropdownMenuEntries: [
          for (final z in zonas) DropdownMenuEntry(value: z, label: z),
        ],
      ),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: const Text('Horario silencioso'),
        subtitle: const Text(
          'Los avisos salen sin sonido. Las alarmas urgentes sí suenan.',
        ),
        value: a.silencio,
        onChanged: (v) => a.repo.guardarAjuste('silencio', v ? '1' : '0'),
      ),
      if (a.silencio)
        Wrap(
          spacing: 10,
          children: [
            OutlinedButton(
              onPressed: () => _hora(context, 'silencioDesde', a.silencioDesde),
              child: Text('Desde ${_hhmm(a.silencioDesde)}'),
            ),
            OutlinedButton(
              onPressed: () => _hora(context, 'silencioHasta', a.silencioHasta),
              child: Text('Hasta ${_hhmm(a.silencioHasta)}'),
            ),
          ],
        ),
      const SizedBox(height: 12),
      Text('Tamaño del texto: ${(a.escalaTexto * 100).round()} %'),
      Slider(
        min: 0.9,
        max: 1.6,
        divisions: 7,
        value: a.escalaTexto.clamp(0.9, 1.6),
        label: '${(a.escalaTexto * 100).round()} %',
        onChanged: (v) => a.repo.guardarAjuste('escala', v.toStringAsFixed(1)),
      ),
      Align(
        alignment: Alignment.centerLeft,
        child: OutlinedButton.icon(
          icon: const Icon(Icons.notifications_outlined),
          label: const Text('Permitir notificaciones'),
          onPressed: () async {
            final ok = await a.avisos.pedirPermiso();
            if (context.mounted) {
              mensaje(
                context,
                ok ? 'Notificaciones permitidas' : 'El sistema no dio permiso',
              );
            }
          },
        ),
      ),
      if (!a.avisos.programables)
        const Text(
          'En esta plataforma los avisos solo llegan con la app abierta.',
        ),
      const SizedBox(height: 24),
      Text('Tus datos', style: titulo),
      const Text(
        'Se guardan solo en este equipo. Haz una copia de vez en cuando.',
      ),
      const SizedBox(height: 10),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          FilledButton.icon(
            icon: const Icon(Icons.save_alt),
            label: const Text('Guardar copia'),
            onPressed: () async {
              final copia = await a.repo.crearCopia();
              if (context.mounted) {
                await _guardarArchivo(
                  context,
                  'recordatorios-copia.json',
                  copia,
                  'application/json',
                );
              }
            },
          ),
          OutlinedButton.icon(
            icon: const Icon(Icons.settings_backup_restore),
            label: const Text('Restaurar copia'),
            onPressed: () => _restaurar(context),
          ),
          OutlinedButton(
            onPressed: () => _guardarArchivo(
              context,
              'recordatorios.csv',
              aCsv(a.recordatorios, categorias),
              'text/csv',
            ),
            child: const Text('Exportar CSV'),
          ),
          OutlinedButton(
            onPressed: () => _guardarArchivo(
              context,
              'recordatorios.ics',
              aIcs(a.recordatorios, a.repo.ahora()),
              'text/calendar',
            ),
            child: const Text('Exportar calendario (.ics)'),
          ),
          TextButton.icon(
            icon: const Icon(Icons.delete_forever_outlined),
            label: const Text('Borrar todos mis datos'),
            onPressed: () async {
              if (await confirmar(
                context,
                'Se borrará todo de este equipo y no se puede deshacer.',
                'Borrar todo',
              )) {
                await a.repo.borrarTodo();
                await a.repo.iniciar();
                a.db.markTablesUpdated(a.db.allTables);
                if (context.mounted) mensaje(context, 'Datos borrados');
              }
            },
          ),
        ],
      ),
    ]);
  }
}

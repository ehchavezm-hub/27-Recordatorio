import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../datos/db.dart';
import '../datos/repositorio.dart';
import '../dominio/fechas.dart';
import '../servicios/almacen.dart';
import 'comunes.dart';
import 'editor.dart';
import 'tema.dart';

Widget columna(List<Widget> hijos) => Align(
  alignment: Alignment.topCenter,
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 760),
    child: ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      children: hijos,
    ),
  ),
);

Widget vacio(String texto) => Padding(
  padding: const EdgeInsets.all(32),
  child: Text(
    texto,
    textAlign: TextAlign.center,
    style: const TextStyle(color: secundario),
  ),
);

enum Filtro { hoy, proximos, vencidos }

class VistaFechas extends StatelessWidget {
  const VistaFechas(this.a, this.filtro, {super.key});

  final Almacen a;
  final Filtro filtro;

  @override
  Widget build(BuildContext context) {
    final ahora = a.repo.ahora();
    final hoy = ahora.toLocal();
    bool entra(Recordatorio r) {
      if (!estaActivo(r)) return false;
      final m = momentoDe(r).toLocal();
      final esHoy =
          m.year == hoy.year && m.month == hoy.month && m.day == hoy.day;
      return switch (filtro) {
        Filtro.hoy => esHoy,
        Filtro.proximos => m.isAfter(hoy) && !esHoy,
        Filtro.vencidos => momentoDe(r).isBefore(ahora),
      };
    }

    final l = a.recordatorios.where(entra).toList();
    final (rotulo, tono) = switch (filtro) {
      Filtro.hoy => ('Para hoy', azul),
      Filtro.proximos => ('Próximos', verde),
      Filtro.vencidos => ('Vencidos', acento),
    };
    return columna([
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: tono,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Text(
              '${l.length}',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: textoSobre(tono)),
            ),
            const SizedBox(width: 8),
            Text(
              rotulo,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: textoSobre(tono)),
            ),
          ],
        ),
      ),
      if (l.isEmpty)
        vacio(switch (filtro) {
          Filtro.hoy => 'No tienes recordatorios para hoy.',
          Filtro.proximos => 'No hay recordatorios próximos.',
          Filtro.vencidos => 'No tienes nada vencido.',
        }),
      for (final r in l) Tarjeta(a, r, key: ValueKey(r.id)),
    ]);
  }
}

class VistaCalendario extends StatefulWidget {
  const VistaCalendario(this.a, {super.key});

  final Almacen a;

  @override
  State<VistaCalendario> createState() => _VistaCalendarioState();
}

class _VistaCalendarioState extends State<VistaCalendario> {
  late DateTime dia = _sinHora(DateTime.now());

  static DateTime _sinHora(DateTime d) => DateTime.utc(d.year, d.month, d.day);

  void _mes(int n) =>
      setState(() => dia = DateTime.utc(dia.year, dia.month + n, 1));

  @override
  Widget build(BuildContext context) {
    final porDia = <DateTime, List<Recordatorio>>{};
    for (final r in widget.a.recordatorios.where(
      (r) => r.estado != 'archivado',
    )) {
      (porDia[_sinHora(deTexto(r.fecha))] ??= []).add(r);
    }
    final primero = DateTime.utc(dia.year, dia.month, 1);
    final dias = DateTime.utc(dia.year, dia.month + 1, 0).day;
    final hoy = _sinHora(DateTime.now());

    return columna([
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            tooltip: 'Mes anterior',
            onPressed: () => _mes(-1),
            icon: const Icon(Icons.chevron_left),
          ),
          Text(
            DateFormat('MMMM yyyy', 'es').format(dia),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          IconButton(
            tooltip: 'Mes siguiente',
            onPressed: () => _mes(1),
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
      GridView.count(
        crossAxisCount: 7,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 1.5,
        children: [
          for (final n in const [
            'Lun',
            'Mar',
            'Mié',
            'Jue',
            'Vie',
            'Sáb',
            'Dom',
          ])
            Center(
              child: Text(n, style: const TextStyle(color: secundario)),
            ),
          for (var i = 1; i < primero.weekday; i++) const SizedBox(),
          for (var n = 1; n <= dias; n++)
            Builder(
              builder: (context) {
                final d = DateTime.utc(dia.year, dia.month, n);
                final cuantos = porDia[d]?.length ?? 0;
                final elegido = d == dia;
                return Semantics(
                  button: true,
                  selected: elegido,
                  label: '$n, $cuantos recordatorios',
                  excludeSemantics: true,
                  onTap: () => setState(() => dia = d),
                  child: InkWell(
                    onTap: () => setState(() => dia = d),
                    child: Container(
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: elegido
                            ? azul
                            : d == hoy
                            ? verde
                            : cuantos > 0
                            ? dorado
                            : claro(dorado, .22),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$n',
                            style: TextStyle(color: elegido ? fondo : tinta),
                          ),
                          if (cuantos > 0)
                            Icon(
                              Icons.circle,
                              size: 7,
                              color: elegido ? fondo : acento,
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      const SizedBox(height: 8),
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: () => abrirEditor(context, widget.a, dia: dia),
          icon: const Icon(Icons.add),
          label: const Text('Agregar en este día'),
        ),
      ),
      for (final r in porDia[dia] ?? const <Recordatorio>[])
        Tarjeta(widget.a, r, key: ValueKey(r.id)),
    ]);
  }
}

class VistaBuscar extends StatefulWidget {
  const VistaBuscar(this.a, {super.key});

  final Almacen a;

  @override
  State<VistaBuscar> createState() => _VistaBuscarState();
}

class _VistaBuscarState extends State<VistaBuscar> {
  String texto = '';
  String? categoria, estado;
  DateTimeRange? rango;

  @override
  Widget build(BuildContext context) {
    final a = widget.a;
    final q = texto.toLowerCase();
    final l = a.recordatorios.where((r) {
      final f = deTexto(r.fecha);
      final d = DateTime(f.year, f.month, f.day);
      return (q.isEmpty ||
              r.titulo.toLowerCase().contains(q) ||
              r.descripcion.toLowerCase().contains(q) ||
              (a.etiquetas[r.id] ?? []).any(
                (e) => e.toLowerCase().contains(q),
              )) &&
          (categoria == null || r.categoriaId == categoria) &&
          (estado == null || r.estado == estado) &&
          (rango == null ||
              (!d.isBefore(rango!.start) && !d.isAfter(rango!.end)));
    }).toList();

    return columna([
      TextField(
        decoration: const InputDecoration(
          labelText: 'Buscar por texto o etiqueta',
          prefixIcon: Icon(Icons.search),
        ),
        onChanged: (v) => setState(() => texto = v),
      ),
      const SizedBox(height: 10),
      Wrap(
        spacing: 10,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          DropdownButton<String?>(
            value: a.categorias.any((c) => c.id == categoria)
                ? categoria
                : null,
            items: [
              const DropdownMenuItem(
                value: null,
                child: Text('Todas las categorías'),
              ),
              for (final c in a.categorias)
                DropdownMenuItem(value: c.id, child: Text(c.nombre)),
            ],
            onChanged: (v) => setState(() => categoria = v),
          ),
          DropdownButton<String?>(
            value: estado,
            items: const [
              DropdownMenuItem(value: null, child: Text('Todos los estados')),
              DropdownMenuItem(value: 'pendiente', child: Text('Pendiente')),
              DropdownMenuItem(value: 'pospuesto', child: Text('Pospuesto')),
              DropdownMenuItem(value: 'completado', child: Text('Completado')),
              DropdownMenuItem(value: 'archivado', child: Text('Archivado')),
            ],
            onChanged: (v) => setState(() => estado = v),
          ),
          OutlinedButton.icon(
            icon: const Icon(Icons.date_range),
            label: Text(
              rango == null
                  ? 'Cualquier fecha'
                  : '${DateFormat('d MMM', 'es').format(rango!.start)} a ${DateFormat('d MMM', 'es').format(rango!.end)}',
            ),
            onPressed: () async {
              final r = await showDateRangePicker(
                context: context,
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
                initialDateRange: rango,
              );
              if (r != null) setState(() => rango = r);
            },
          ),
          if (rango != null)
            TextButton(
              onPressed: () => setState(() => rango = null),
              child: const Text('Quitar fechas'),
            ),
        ],
      ),
      const SizedBox(height: 8),
      if (l.isEmpty) vacio('Sin resultados.'),
      for (final r in l) Tarjeta(a, r, key: ValueKey(r.id)),
    ]);
  }
}

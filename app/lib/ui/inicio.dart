import 'package:material_ui/material_ui.dart';

import '../servicios/almacen.dart';
import 'ajustes.dart';
import 'comunes.dart';
import 'editor.dart';
import 'organizar.dart';
import 'tema.dart';
import 'vistas.dart';

const _coloresMenu = [
  acento,
  azul,
  dorado,
  verde,
  azul,
  acento,
  secundario,
  verde,
];

const _secciones = <(String, IconData)>[
  ('Hoy', Icons.today_outlined),
  ('Próximos', Icons.upcoming_outlined),
  ('Vencidos', Icons.history_toggle_off),
  ('Calendario', Icons.calendar_month_outlined),
  ('Lista y búsqueda', Icons.search),
  ('Listas y categorías', Icons.folder_outlined),
  ('Papelera', Icons.delete_outline),
  ('Ajustes', Icons.settings_outlined),
];

class Inicio extends StatefulWidget {
  const Inicio(this.a, {super.key});

  final Almacen a;

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  int seccion = 0;

  Widget _vista(Almacen a) => switch (seccion) {
    0 => VistaFechas(a, Filtro.hoy, key: const ValueKey(0)),
    1 => VistaFechas(a, Filtro.proximos, key: const ValueKey(1)),
    2 => VistaFechas(a, Filtro.vencidos, key: const ValueKey(2)),
    3 => VistaCalendario(a),
    4 => VistaBuscar(a),
    5 => VistaListas(a),
    6 => VistaPapelera(a),
    _ => VistaAjustes(a),
  };

  Widget _menu(bool enCajon) => ColoredBox(
    color: claro(dorado, .16),
    child: ListView(
      padding: const EdgeInsets.all(8),
      children: [
        for (final (i, (nombre, icono)) in _secciones.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            // Material propio: así se ve el color de la opción elegida.
            child: Material(
              color: i == seccion ? _coloresMenu[i] : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              child: ListTile(
                leading: CircleAvatar(
                  radius: 17,
                  backgroundColor: i == seccion ? fondo : _coloresMenu[i],
                  child: Icon(
                    icono,
                    size: 19,
                    color: i == seccion ? tinta : textoSobre(_coloresMenu[i]),
                  ),
                ),
                title: Text(nombre),
                selected: i == seccion,
                selectedColor: textoSobre(_coloresMenu[i]),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                onTap: () {
                  setState(() => seccion = i);
                  if (enCajon) Navigator.pop(context);
                },
              ),
            ),
          ),
      ],
    ),
  );

  /// Aviso dentro de la app.
  Widget _sonando(Almacen a) => Column(
    children: [
      for (final r in a.sonando)
        MaterialBanner(
          backgroundColor: suave,
          leading: Icon(
            r.urgente ? Icons.alarm : Icons.notifications_active_outlined,
            color: acento,
          ),
          content: Text(r.titulo),
          actions: [
            TextButton(
              onPressed: () => a.repo.completar(r.id),
              child: const Text('Completar'),
            ),
            TextButton(
              onPressed: () => posponer(a, r, '5m'),
              child: const Text('5 min'),
            ),
            TextButton(
              onPressed: () => posponer(a, r, '1h'),
              child: const Text('1 h'),
            ),
            TextButton(
              onPressed: () => posponer(a, r, 'manana'),
              child: const Text('Mañana'),
            ),
            TextButton(
              onPressed: () => a.descartar(r),
              child: const Text('Cerrar'),
            ),
          ],
        ),
    ],
  );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.a,
    builder: (context, _) {
      final a = widget.a;
      final ancho = MediaQuery.sizeOf(context).width >= 900;
      return Scaffold(
        appBar: AppBar(title: Text(_secciones[seccion].$1)),
        drawer: ancho ? null : Drawer(child: SafeArea(child: _menu(true))),
        floatingActionButton: seccion < 6
            ? FloatingActionButton.extended(
                onPressed: () => abrirEditor(context, a),
                icon: const Icon(Icons.add),
                label: const Text('Nuevo'),
              )
            : null,
        body: Row(
          children: [
            if (ancho) ...[
              SizedBox(width: 240, child: _menu(false)),
              const VerticalDivider(width: 1),
            ],
            Expanded(
              child: Column(
                children: [
                  _sonando(a),
                  Expanded(child: _vista(a)),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

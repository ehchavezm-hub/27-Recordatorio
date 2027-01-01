import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recordatorio/datos/db.dart';
import 'package:recordatorio/datos/repositorio.dart';
import 'package:recordatorio/dominio/repeticion.dart';
import 'package:recordatorio/main.dart';
import 'package:recordatorio/servicios/almacen.dart';
import 'package:recordatorio/servicios/avisos.dart';
import 'package:timezone/data/latest.dart' as tzdata;

void main() {
  test('el aviso dentro de la app salta al llegar la hora', () async {
    tzdata.initializeTimeZones();
    var ahora = DateTime.utc(2027, 1, 1, 12);
    final a = Almacen(
      Repositorio(BaseDatos(NativeDatabase.memory()), ahora: () => ahora),
      Avisos(),
      'America/Lima',
    );
    await a.iniciar(conReloj: false);
    await a.repo.guardar(
      DatosRecordatorio(
        titulo: 'Pastilla',
        fecha: '2027-01-01T08:00',
        zona: 'America/Lima',
        tipo: TipoRepeticion.diaria,
      ),
    );
    await a.recargar();
    // Hay varias repeticiones programables por delante.
    expect(a.proximosAvisos().length, 20);
    await a.revisar();
    expect(a.sonando, isEmpty);
    ahora = DateTime.utc(2027, 1, 1, 13);
    await a.revisar();
    expect(a.sonando.single.titulo, 'Pastilla');
    a.dispose();
    await a.db.close();
  });

  testWidgets('crea un recordatorio desde la pantalla', (tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    late Almacen a;
    await tester.runAsync(() async {
      tzdata.initializeTimeZones();
      await initializeDateFormatting('es');
      a = Almacen(
        Repositorio(BaseDatos(NativeDatabase.memory())),
        Avisos(),
        'America/Lima',
      );
      await a.iniciar(conReloj: false);
    });
    Future<void> asentar() async {
      for (var i = 0; i < 5; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await tester.pumpWidget(App(a));
    await asentar();
    await tester.tap(find.text('Nuevo'));
    await asentar();
    await tester.enterText(
      find.widgetWithText(TextField, 'Título'),
      'Pagar la luz',
    );
    await tester.pump();
    expect(find.text('Sugerencia: Casa'), findsOneWidget);
    await tester.tap(find.text('Guardar'));
    await asentar();
    expect(a.recordatorios.single.titulo, 'Pagar la luz');
    expect(tester.takeException(), null);

    await tester.runAsync(() async {
      a.dispose();
      await a.db.close();
    });
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}

import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'datos/db.dart';
import 'datos/repositorio.dart';
import 'servicios/almacen.dart';
import 'servicios/avisos.dart';
import 'ui/inicio.dart';
import 'ui/tema.dart';

Future<String> _zonaDelEquipo() async {
  try {
    final z = (await FlutterTimezone.getLocalTimezone()).identifier;
    tz.getLocation(z);
    return z;
  } catch (_) {
    return 'America/Lima';
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tzdata.initializeTimeZones();
  await initializeDateFormatting('es');
  final avisos = Avisos();
  await avisos.iniciar();
  final almacen = Almacen(
    Repositorio(BaseDatos()),
    avisos,
    await _zonaDelEquipo(),
  );
  await almacen.iniciar();
  runApp(App(almacen));
}

class App extends StatelessWidget {
  const App(this.almacen, {super.key});

  final Almacen almacen;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Recordatorios',
    debugShowCheckedModeBanner: false,
    theme: temaClaro(),
    themeMode: ThemeMode.light,
    locale: const Locale('es'),
    supportedLocales: const [Locale('es')],
    localizationsDelegates: const [
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    builder: (context, hijo) => ListenableBuilder(
      listenable: almacen,
      builder: (context, _) {
        final mq = MediaQuery.of(context);
        return MediaQuery(
          // Respeta el tamaño del sistema y suma el ajuste de la app.
          data: mq.copyWith(
            textScaler: TextScaler.linear(
              mq.textScaler.scale(1) * almacen.escalaTexto,
            ),
          ),
          child: hijo!,
        );
      },
    ),
    home: Inicio(almacen),
  );
}

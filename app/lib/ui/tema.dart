import 'package:material_ui/material_ui.dart';

/// Paleta 01 "Papel y tinta". La app usa solo tema claro.
const fondo = Color(0xFFFFFFFF);
const tinta = Color(0xFF141414);
const secundario = Color(0xFF6B7078);
const acento = Color(0xFFA65E3A);
const azul = Color(0xFF2F4858);
const verde = Color(0xFF7A8B6F);
const dorado = Color(0xFFC9A45C);
const suave = Color(0xFFF6F5F1);
const linea = Color(0xFFE3E1DC);

/// Texto legible sobre cada color de la paleta.
Color textoSobre(Color c) => c == verde || c == dorado ? tinta : fondo;

/// Fondo claro de un color de la paleta.
Color claro(Color c, [double fuerza = .14]) =>
    Color.alphaBlend(c.withValues(alpha: fuerza), fondo);

/// Colores de prioridad: baja, media, alta.
const coloresPrioridad = [verde, dorado, acento];

class Pastilla extends StatelessWidget {
  const Pastilla(this.texto, this.color, {super.key});

  final String texto;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      texto,
      style: Theme.of(context).textTheme.labelMedium
          ?.copyWith(color: textoSobre(color)),
    ),
  );
}

const coloresCategoria = [azul, acento, verde, dorado, secundario, tinta];

const iconosCategoria = <String, IconData>{
  'salud': Icons.favorite_outline,
  'trabajo': Icons.work_outline,
  'casa': Icons.home_outlined,
  'dinero': Icons.payments_outlined,
  'estudio': Icons.school_outlined,
  'otro': Icons.label_outline,
};

TextStyle _normal(double tam, [Color color = tinta]) => TextStyle(
  fontFamily: 'Figtree',
  fontSize: tam,
  fontWeight: FontWeight.w400,
  fontVariations: const [FontVariation('wght', 400)],
  color: color,
);

ThemeData temaClaro() {
  // Toda la tipografía en peso normal: sin negritas.
  final textos = TextTheme(
    displayLarge: _normal(52),
    displayMedium: _normal(44),
    displaySmall: _normal(28),
    headlineLarge: _normal(30),
    headlineMedium: _normal(26),
    headlineSmall: _normal(22),
    titleLarge: _normal(18),
    titleMedium: _normal(16),
    titleSmall: _normal(14),
    bodyLarge: _normal(16),
    bodyMedium: _normal(14),
    bodySmall: _normal(12.5, secundario),
    labelLarge: _normal(14),
    labelMedium: _normal(12.5),
    labelSmall: _normal(11.5),
  );
  const esquema = ColorScheme.light(
    primary: acento,
    onPrimary: fondo,
    secondary: azul,
    onSecondary: fondo,
    secondaryContainer: suave,
    onSecondaryContainer: tinta,
    primaryContainer: suave,
    onPrimaryContainer: tinta,
    surface: fondo,
    onSurface: tinta,
    onSurfaceVariant: secundario,
    surfaceContainerHighest: suave,
    surfaceContainerHigh: fondo,
    surfaceContainer: fondo,
    surfaceContainerLow: fondo,
    outline: secundario,
    outlineVariant: linea,
    error: acento,
  );
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: esquema,
    fontFamily: 'Figtree',
    textTheme: textos,
    scaffoldBackgroundColor: fondo,
    appBarTheme: AppBarTheme(
      backgroundColor: acento,
      foregroundColor: fondo,
      surfaceTintColor: acento,
      titleTextStyle: textos.titleLarge?.copyWith(color: fondo),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: azul,
      foregroundColor: fondo,
    ),
    cardTheme: const CardThemeData(
      color: fondo,
      elevation: 0,
      margin: EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: linea),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
    ),
    dividerTheme: const DividerThemeData(color: linea),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      isDense: true,
    ),
  );
}

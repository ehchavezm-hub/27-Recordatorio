import 'package:timezone/timezone.dart' as tz;

/// Las fechas se guardan como hora de pared sin zona: "yyyy-MM-ddTHH:mm".
String aTexto(DateTime f) {
  String d(int n, [int w = 2]) => n.toString().padLeft(w, '0');
  return '${d(f.year, 4)}-${d(f.month)}-${d(f.day)}T${d(f.hour)}:${d(f.minute)}';
}

/// Se interpreta como UTC solo para hacer cálculos sin saltos de horario.
DateTime deTexto(String s) => DateTime.parse('${s}Z');

/// Instante real de una hora de pared en una zona horaria.
DateTime instante(String fecha, String zona) {
  final f = deTexto(fecha);
  final lugar = tz.getLocation(zona);
  return tz.TZDateTime(lugar, f.year, f.month, f.day, f.hour, f.minute).toUtc();
}

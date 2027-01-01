import 'fechas.dart';

enum TipoRepeticion {
  ninguna('No se repite'),
  diaria('Cada día'),
  semanal('Cada semana'),
  mensual('Cada mes'),
  anual('Cada año'),
  cadaNDias('Cada N días'),
  diasSemana('Días de la semana');

  const TipoRepeticion(this.nombre);
  final String nombre;
}

/// Fecha siguiente a [actual], o null si no se repite.
/// [inicio] fija el día del mes: 31 de enero pasa a 28 de febrero y vuelve al 31.
String? siguienteFecha({
  required TipoRepeticion tipo,
  required String actual,
  required String inicio,
  int intervalo = 1,
  Set<int> dias = const {},
}) {
  final a = deTexto(actual);
  final ancla = deTexto(inicio);
  DateTime masDias(int n) => a.add(Duration(days: n));

  DateTime enMes(int anio, int mes, int dia) {
    final primero = DateTime.utc(anio, mes, 1);
    final ultimo = DateTime.utc(primero.year, primero.month + 1, 0).day;
    return DateTime.utc(
      primero.year,
      primero.month,
      dia > ultimo ? ultimo : dia,
      a.hour,
      a.minute,
    );
  }

  switch (tipo) {
    case TipoRepeticion.ninguna:
      return null;
    case TipoRepeticion.diaria:
      return aTexto(masDias(1));
    case TipoRepeticion.semanal:
      return aTexto(masDias(7));
    case TipoRepeticion.mensual:
      return aTexto(enMes(a.year, a.month + 1, ancla.day));
    case TipoRepeticion.anual:
      return aTexto(enMes(a.year + 1, ancla.month, ancla.day));
    case TipoRepeticion.cadaNDias:
      return aTexto(masDias(intervalo < 1 ? 1 : intervalo));
    case TipoRepeticion.diasSemana:
      for (var n = 1; n <= 7; n++) {
        if (dias.contains(masDias(n).weekday)) return aTexto(masDias(n));
      }
      return null;
  }
}

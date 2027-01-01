import '../datos/db.dart';
import 'fechas.dart';

String _csv(String s) {
  // Evita que una hoja de cálculo ejecute el texto como fórmula.
  if (s.startsWith(RegExp(r'[=+\-@\t\r]'))) s = "'$s";
  return '"${s.replaceAll('"', '""')}"';
}

String aCsv(List<Recordatorio> lista, Map<String, String> categorias) {
  final filas = ['Título,Descripción,Fecha,Zona,Prioridad,Estado,Categoría'];
  for (final r in lista) {
    filas.add(
      [
        r.titulo,
        r.descripcion,
        r.fecha.replaceFirst('T', ' '),
        r.zona,
        const ['Baja', 'Media', 'Alta'][r.prioridad],
        r.estado,
        categorias[r.categoriaId] ?? '',
      ].map(_csv).join(','),
    );
  }
  return '\uFEFF${filas.join('\r\n')}\r\n';
}

String _ics(String s) => s
    .replaceAll(r'\', r'\\')
    .replaceAll(';', r'\;')
    .replaceAll(',', r'\,')
    .replaceAll('\r', '')
    .replaceAll('\n', r'\n');

String _utc(DateTime f) => '${aTexto(f).replaceAll(RegExp(r'[-:]'), '')}00Z';

const _dias = ['MO', 'TU', 'WE', 'TH', 'FR', 'SA', 'SU'];

String? _regla(Recordatorio r) => switch (r.repTipo) {
  'diaria' => 'FREQ=DAILY',
  'semanal' => 'FREQ=WEEKLY',
  'mensual' => 'FREQ=MONTHLY',
  'anual' => 'FREQ=YEARLY',
  'cadaNDias' => 'FREQ=DAILY;INTERVAL=${r.repIntervalo}',
  'diasSemana' =>
    'FREQ=WEEKLY;BYDAY=${r.repDias.split(',').map((d) => _dias[int.parse(d) - 1]).join(',')}',
  _ => null,
};

String aIcs(List<Recordatorio> lista, DateTime ahora) {
  final l = ['BEGIN:VCALENDAR', 'VERSION:2.0', 'PRODID:-//recordatorio//ES'];
  for (final r in lista) {
    final regla = _regla(r);
    l.addAll([
      'BEGIN:VEVENT',
      'UID:${r.id}',
      'DTSTAMP:${_utc(ahora)}',
      // Hora local con su zona: así los días de la semana no se corren.
      'DTSTART;TZID=${r.zona}:${r.fecha.replaceAll(RegExp(r'[-:]'), '')}00',
      'SUMMARY:${_ics(r.titulo)}',
      if (r.descripcion.isNotEmpty) 'DESCRIPTION:${_ics(r.descripcion)}',
      if (regla != null) 'RRULE:$regla',
      'END:VEVENT',
    ]);
  }
  l.add('END:VCALENDAR');
  return '${l.join('\r\n')}\r\n';
}

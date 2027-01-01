import 'package:flutter_test/flutter_test.dart';
import 'package:recordatorio/dominio/repeticion.dart';
import 'package:recordatorio/dominio/silencio.dart';
import 'package:recordatorio/dominio/sugerencias.dart';

String? sig(
  TipoRepeticion t,
  String actual, {
  String? inicio,
  int n = 1,
  Set<int> dias = const {},
}) => siguienteFecha(
  tipo: t,
  actual: actual,
  inicio: inicio ?? actual,
  intervalo: n,
  dias: dias,
);

void main() {
  test('repeticiones simples', () {
    expect(sig(TipoRepeticion.ninguna, '2027-01-01T09:00'), null);
    expect(sig(TipoRepeticion.diaria, '2027-12-31T09:00'), '2028-01-01T09:00');
    expect(sig(TipoRepeticion.semanal, '2027-01-01T09:00'), '2027-01-08T09:00');
    expect(
      sig(TipoRepeticion.cadaNDias, '2027-01-01T09:00', n: 10),
      '2027-01-11T09:00',
    );
  });

  test('fin de mes: recupera el día original', () {
    final feb = sig(TipoRepeticion.mensual, '2027-01-31T08:30');
    expect(feb, '2027-02-28T08:30');
    expect(
      sig(TipoRepeticion.mensual, feb!, inicio: '2027-01-31T08:30'),
      '2027-03-31T08:30',
    );
  });

  test('29 de febrero', () {
    expect(sig(TipoRepeticion.anual, '2028-02-29T10:00'), '2029-02-28T10:00');
    expect(
      sig(TipoRepeticion.anual, '2031-02-28T10:00', inicio: '2028-02-29T10:00'),
      '2032-02-29T10:00',
    );
  });

  test('días concretos de la semana', () {
    // El 1 de enero de 2027 es viernes.
    expect(
      sig(TipoRepeticion.diasSemana, '2027-01-01T09:00', dias: {1, 3}),
      '2027-01-04T09:00',
    );
  });

  test('horario silencioso que cruza la medianoche', () {
    expect(enSilencio(23 * 60, 22 * 60, 7 * 60), true);
    expect(enSilencio(6 * 60, 22 * 60, 7 * 60), true);
    expect(enSilencio(7 * 60, 22 * 60, 7 * 60), false);
    expect(enSilencio(12 * 60, 22 * 60, 7 * 60), false);
  });

  test('sugerencia de categoría por palabras completas', () {
    expect(sugerirCategoria('Pagar la luz'), 'Casa');
    expect(sugerirCategoria('Cita con el médico'), 'Salud');
    expect(sugerirCategoria('Gastón llamará'), null);
  });
}

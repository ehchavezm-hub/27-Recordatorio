import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recordatorio/datos/db.dart';
import 'package:recordatorio/datos/repositorio.dart';
import 'package:recordatorio/dominio/exportar.dart';
import 'package:recordatorio/dominio/repeticion.dart';
import 'package:timezone/data/latest.dart' as tzdata;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late BaseDatos db;
  late Repositorio repo;
  var ahora = DateTime.utc(2027, 1, 1, 12);

  setUpAll(tzdata.initializeTimeZones);
  setUp(() async {
    ahora = DateTime.utc(2027, 1, 1, 12);
    db = BaseDatos(NativeDatabase.memory());
    repo = Repositorio(db, ahora: () => ahora);
    await repo.iniciar();
  });
  tearDown(() => db.close());

  DatosRecordatorio datos({
    String titulo = 'Pagar luz',
    String fecha = '2027-01-01T08:00',
    TipoRepeticion tipo = TipoRepeticion.ninguna,
  }) => DatosRecordatorio(
    titulo: titulo,
    fecha: fecha,
    zona: 'America/Lima',
    tipo: tipo,
    subtareas: [('Buscar recibo', true)],
    etiquetas: ['banco', 'Banco'],
  );

  test('completar uno sin repetición', () async {
    final id = await repo.guardar(datos());
    await repo.completar(id);
    expect((await repo.uno(id)).estado, 'completado');
    await repo.completar(id);
    expect(await db.select(db.ocurrencias).get(), hasLength(1));
  });

  test('completar uno repetido pasa al siguiente y limpia subtareas', () async {
    final id = await repo.guardar(datos(tipo: TipoRepeticion.diaria));
    await repo.completar(id);
    final r = await repo.uno(id);
    expect((r.fecha, r.estado), ('2027-01-02T08:00', 'pendiente'));
    expect((await db.select(db.subtareas).get()).single.hecha, false);
  });

  test('registra incumplimientos', () async {
    final id = await repo.guardar(datos(tipo: TipoRepeticion.diaria));
    // Lima es UTC-5: las 08:00 del día 4 son las 13:00 UTC.
    ahora = DateTime.utc(2027, 1, 4, 13);
    await repo.registrarIncumplidas();
    await repo.registrarIncumplidas();
    expect((await repo.uno(id)).fecha, '2027-01-04T08:00');
    final o = await db.select(db.ocurrencias).get();
    expect(o.map((x) => x.resultado), [
      'incumplida',
      'incumplida',
      'incumplida',
    ]);
  });

  test('posponer y cambiar la fecha', () async {
    final id = await repo.guardar(datos());
    await repo.posponer(id, ahora.add(const Duration(hours: 1)));
    var r = await repo.uno(id);
    expect(momentoDe(r), DateTime.utc(2027, 1, 1, 13));
    await repo.guardar(datos(fecha: '2027-01-05T08:00'), id: id);
    r = await repo.uno(id);
    expect((r.estado, r.pospuestoHasta), ('pendiente', null));
  });

  test('papelera: recuperar y borrar a los 30 días', () async {
    final a = await repo.guardar(datos());
    final b = await repo.guardar(datos(titulo: 'Otro'));
    await repo.aPapelera(a);
    await repo.aPapelera(b);
    await repo.restaurar(b);
    ahora = ahora.add(const Duration(days: 31));
    await repo.vaciarPapeleraVencida();
    final quedan = await db.select(db.recordatorios).get();
    expect(quedan.map((r) => r.id), [b]);
  });

  test('duplicar conserva subtareas, etiquetas y adjuntos', () async {
    final id = await repo.guardar(datos());
    await repo.adjuntar(id, 'recibo.txt', Uint8List.fromList([1, 2, 3]));
    await repo.duplicar(id);
    expect(await db.select(db.subtareas).get(), hasLength(2));
    expect(await db.select(db.etiquetas).get(), hasLength(1));
    expect(await db.select(db.etiquetasDeRecordatorio).get(), hasLength(2));
    expect(await db.select(db.adjuntos).get(), hasLength(2));
  });

  test('copia de seguridad: guardar, borrar todo y restaurar', () async {
    final id = await repo.guardar(datos());
    await repo.adjuntar(id, 'a.bin', Uint8List.fromList([0, 255, 7]));
    final copia = await repo.crearCopia();
    await repo.borrarTodo();
    expect(await db.select(db.recordatorios).get(), isEmpty);
    await repo.restaurarCopia(copia);
    expect((await repo.uno(id)).titulo, 'Pagar luz');
    expect((await db.select(db.adjuntos).get()).single.contenido, [0, 255, 7]);
  });

  test('una copia inválida no cambia nada', () async {
    await repo.guardar(datos());
    await expectLater(repo.restaurarCopia('{"x":1}'), throwsFormatException);
    await expectLater(
      repo.restaurarCopia(
        '{"app":"recordatorio","version":1,"tablas":{"recordatorios":[{"id":"z"}]}}',
      ),
      throwsA(anything),
    );
    expect(await db.select(db.recordatorios).get(), hasLength(1));
  });

  test('exportar a CSV y a calendario', () async {
    await repo.guardar(
      datos(titulo: '=SUMA(1), "x"', tipo: TipoRepeticion.diaria),
    );
    final l = await db.select(db.recordatorios).get();
    expect(aCsv(l, {}), contains('"\'=SUMA(1), ""x"""'));
    final ics = aIcs(l, ahora);
    expect(ics, contains('DTSTART;TZID=America/Lima:20270101T080000'));
    expect(ics, contains('RRULE:FREQ=DAILY'));
    expect(ics, contains(r'SUMMARY:=SUMA(1)\, "x"'));
  });

  test('crear y renombrar etiquetas', () async {
    final id = await repo.guardar(datos());
    final banco = (await db.select(db.etiquetas).get()).single;
    expect(await repo.guardarEtiqueta('BANCO'), 'banco');
    await repo.guardarEtiqueta('casa');
    await expectLater(
      repo.guardarEtiqueta('Casa', id: banco.id),
      throwsArgumentError,
    );
    await repo.guardarEtiqueta('pagos', id: banco.id);
    final marca = (await db.select(db.etiquetasDeRecordatorio).get()).single;
    expect((marca.recordatorioId, marca.etiquetaId), (id, banco.id));
    expect(await db.select(db.etiquetas).get(), hasLength(2));
  });
}

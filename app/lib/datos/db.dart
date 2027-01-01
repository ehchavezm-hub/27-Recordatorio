import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

part 'db.g.dart';

/// Columnas comunes desde el primer día, para que el Nivel 2 pueda sincronizar.
mixin Registro on Table {
  TextColumn get id => text()();
  IntColumn get actualizado => integer()();
  IntColumn get borrado => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Recordatorios extends Table with Registro {
  TextColumn get titulo => text()();
  TextColumn get descripcion => text().withDefault(const Constant(''))();

  /// Hora de pared "yyyy-MM-ddTHH:mm" de la ocurrencia actual.
  TextColumn get fecha => text()();

  /// Primera fecha. Conserva el día del mes original en repeticiones.
  TextColumn get inicio => text()();
  TextColumn get zona => text()();
  IntColumn get prioridad => integer().withDefault(const Constant(1))();
  TextColumn get estado => text().withDefault(const Constant('pendiente'))();
  BoolColumn get urgente => boolean().withDefault(const Constant(false))();
  TextColumn get repTipo => text().withDefault(const Constant('ninguna'))();
  IntColumn get repIntervalo => integer().withDefault(const Constant(1))();

  /// Días de la semana (1 = lunes) separados por comas.
  TextColumn get repDias => text().withDefault(const Constant(''))();

  /// Instante UTC en milisegundos hasta el que se pospuso.
  IntColumn get pospuestoHasta => integer().nullable()();
  TextColumn get categoriaId => text().nullable()();
  TextColumn get listaId => text().nullable()();
  IntColumn get orden => integer().withDefault(const Constant(0))();
}

class Ocurrencias extends Table with Registro {
  TextColumn get recordatorioId => text()();
  TextColumn get fecha => text()();

  /// "completada" o "incumplida".
  TextColumn get resultado => text()();
}

class Subtareas extends Table with Registro {
  TextColumn get recordatorioId => text()();
  TextColumn get texto => text()();
  BoolColumn get hecha => boolean().withDefault(const Constant(false))();
  IntColumn get orden => integer().withDefault(const Constant(0))();
}

class Adjuntos extends Table with Registro {
  TextColumn get recordatorioId => text()();
  TextColumn get nombre => text()();
  BlobColumn get contenido => blob()();
}

class Categorias extends Table with Registro {
  TextColumn get nombre => text()();
  IntColumn get color => integer()();
  TextColumn get icono => text()();
}

class Etiquetas extends Table with Registro {
  TextColumn get nombre => text()();
}

class EtiquetasDeRecordatorio extends Table with Registro {
  TextColumn get recordatorioId => text()();
  TextColumn get etiquetaId => text()();
}

class Listas extends Table with Registro {
  TextColumn get nombre => text()();
}

class Ajustes extends Table {
  TextColumn get clave => text()();
  TextColumn get valor => text()();

  @override
  Set<Column> get primaryKey => {clave};
}

@DriftDatabase(
  tables: [
    Recordatorios,
    Ocurrencias,
    Subtareas,
    Adjuntos,
    Categorias,
    Etiquetas,
    EtiquetasDeRecordatorio,
    Listas,
    Ajustes,
  ],
)
class BaseDatos extends _$BaseDatos {
  BaseDatos([QueryExecutor? ejecutor])
    : super(
        ejecutor ??
            driftDatabase(
              name: 'recordatorio',
              // La carpeta de datos de la app existe en todos los sistemas.
              native: const DriftNativeOptions(
                databaseDirectory: getApplicationSupportDirectory,
              ),
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 1;
}

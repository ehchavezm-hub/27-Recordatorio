// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'db.dart';

// ignore_for_file: type=lint
class $RecordatoriosTable extends Recordatorios
    with TableInfo<$RecordatoriosTable, Recordatorio> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecordatoriosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoMeta = const VerificationMeta(
    'actualizado',
  );
  @override
  late final GeneratedColumn<int> actualizado = GeneratedColumn<int>(
    'actualizado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _borradoMeta = const VerificationMeta(
    'borrado',
  );
  @override
  late final GeneratedColumn<int> borrado = GeneratedColumn<int>(
    'borrado',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tituloMeta = const VerificationMeta('titulo');
  @override
  late final GeneratedColumn<String> titulo = GeneratedColumn<String>(
    'titulo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<String> fecha = GeneratedColumn<String>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inicioMeta = const VerificationMeta('inicio');
  @override
  late final GeneratedColumn<String> inicio = GeneratedColumn<String>(
    'inicio',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _zonaMeta = const VerificationMeta('zona');
  @override
  late final GeneratedColumn<String> zona = GeneratedColumn<String>(
    'zona',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prioridadMeta = const VerificationMeta(
    'prioridad',
  );
  @override
  late final GeneratedColumn<int> prioridad = GeneratedColumn<int>(
    'prioridad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendiente'),
  );
  static const VerificationMeta _urgenteMeta = const VerificationMeta(
    'urgente',
  );
  @override
  late final GeneratedColumn<bool> urgente = GeneratedColumn<bool>(
    'urgente',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("urgente" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _repTipoMeta = const VerificationMeta(
    'repTipo',
  );
  @override
  late final GeneratedColumn<String> repTipo = GeneratedColumn<String>(
    'rep_tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ninguna'),
  );
  static const VerificationMeta _repIntervaloMeta = const VerificationMeta(
    'repIntervalo',
  );
  @override
  late final GeneratedColumn<int> repIntervalo = GeneratedColumn<int>(
    'rep_intervalo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _repDiasMeta = const VerificationMeta(
    'repDias',
  );
  @override
  late final GeneratedColumn<String> repDias = GeneratedColumn<String>(
    'rep_dias',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _pospuestoHastaMeta = const VerificationMeta(
    'pospuestoHasta',
  );
  @override
  late final GeneratedColumn<int> pospuestoHasta = GeneratedColumn<int>(
    'pospuesto_hasta',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<String> categoriaId = GeneratedColumn<String>(
    'categoria_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _listaIdMeta = const VerificationMeta(
    'listaId',
  );
  @override
  late final GeneratedColumn<String> listaId = GeneratedColumn<String>(
    'lista_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    actualizado,
    borrado,
    titulo,
    descripcion,
    fecha,
    inicio,
    zona,
    prioridad,
    estado,
    urgente,
    repTipo,
    repIntervalo,
    repDias,
    pospuestoHasta,
    categoriaId,
    listaId,
    orden,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recordatorios';
  @override
  VerificationContext validateIntegrity(
    Insertable<Recordatorio> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('actualizado')) {
      context.handle(
        _actualizadoMeta,
        actualizado.isAcceptableOrUnknown(
          data['actualizado']!,
          _actualizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoMeta);
    }
    if (data.containsKey('borrado')) {
      context.handle(
        _borradoMeta,
        borrado.isAcceptableOrUnknown(data['borrado']!, _borradoMeta),
      );
    }
    if (data.containsKey('titulo')) {
      context.handle(
        _tituloMeta,
        titulo.isAcceptableOrUnknown(data['titulo']!, _tituloMeta),
      );
    } else if (isInserting) {
      context.missing(_tituloMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('inicio')) {
      context.handle(
        _inicioMeta,
        inicio.isAcceptableOrUnknown(data['inicio']!, _inicioMeta),
      );
    } else if (isInserting) {
      context.missing(_inicioMeta);
    }
    if (data.containsKey('zona')) {
      context.handle(
        _zonaMeta,
        zona.isAcceptableOrUnknown(data['zona']!, _zonaMeta),
      );
    } else if (isInserting) {
      context.missing(_zonaMeta);
    }
    if (data.containsKey('prioridad')) {
      context.handle(
        _prioridadMeta,
        prioridad.isAcceptableOrUnknown(data['prioridad']!, _prioridadMeta),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('urgente')) {
      context.handle(
        _urgenteMeta,
        urgente.isAcceptableOrUnknown(data['urgente']!, _urgenteMeta),
      );
    }
    if (data.containsKey('rep_tipo')) {
      context.handle(
        _repTipoMeta,
        repTipo.isAcceptableOrUnknown(data['rep_tipo']!, _repTipoMeta),
      );
    }
    if (data.containsKey('rep_intervalo')) {
      context.handle(
        _repIntervaloMeta,
        repIntervalo.isAcceptableOrUnknown(
          data['rep_intervalo']!,
          _repIntervaloMeta,
        ),
      );
    }
    if (data.containsKey('rep_dias')) {
      context.handle(
        _repDiasMeta,
        repDias.isAcceptableOrUnknown(data['rep_dias']!, _repDiasMeta),
      );
    }
    if (data.containsKey('pospuesto_hasta')) {
      context.handle(
        _pospuestoHastaMeta,
        pospuestoHasta.isAcceptableOrUnknown(
          data['pospuesto_hasta']!,
          _pospuestoHastaMeta,
        ),
      );
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    }
    if (data.containsKey('lista_id')) {
      context.handle(
        _listaIdMeta,
        listaId.isAcceptableOrUnknown(data['lista_id']!, _listaIdMeta),
      );
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Recordatorio map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Recordatorio(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      actualizado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actualizado'],
      )!,
      borrado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}borrado'],
      ),
      titulo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}titulo'],
      )!,
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha'],
      )!,
      inicio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inicio'],
      )!,
      zona: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}zona'],
      )!,
      prioridad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prioridad'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      urgente: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}urgente'],
      )!,
      repTipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rep_tipo'],
      )!,
      repIntervalo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rep_intervalo'],
      )!,
      repDias: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rep_dias'],
      )!,
      pospuestoHasta: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pospuesto_hasta'],
      ),
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}categoria_id'],
      ),
      listaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lista_id'],
      ),
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
    );
  }

  @override
  $RecordatoriosTable createAlias(String alias) {
    return $RecordatoriosTable(attachedDatabase, alias);
  }
}

class Recordatorio extends DataClass implements Insertable<Recordatorio> {
  final String id;
  final int actualizado;
  final int? borrado;
  final String titulo;
  final String descripcion;

  /// Hora de pared "yyyy-MM-ddTHH:mm" de la ocurrencia actual.
  final String fecha;

  /// Primera fecha. Conserva el día del mes original en repeticiones.
  final String inicio;
  final String zona;
  final int prioridad;
  final String estado;
  final bool urgente;
  final String repTipo;
  final int repIntervalo;

  /// Días de la semana (1 = lunes) separados por comas.
  final String repDias;

  /// Instante UTC en milisegundos hasta el que se pospuso.
  final int? pospuestoHasta;
  final String? categoriaId;
  final String? listaId;
  final int orden;
  const Recordatorio({
    required this.id,
    required this.actualizado,
    this.borrado,
    required this.titulo,
    required this.descripcion,
    required this.fecha,
    required this.inicio,
    required this.zona,
    required this.prioridad,
    required this.estado,
    required this.urgente,
    required this.repTipo,
    required this.repIntervalo,
    required this.repDias,
    this.pospuestoHasta,
    this.categoriaId,
    this.listaId,
    required this.orden,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['actualizado'] = Variable<int>(actualizado);
    if (!nullToAbsent || borrado != null) {
      map['borrado'] = Variable<int>(borrado);
    }
    map['titulo'] = Variable<String>(titulo);
    map['descripcion'] = Variable<String>(descripcion);
    map['fecha'] = Variable<String>(fecha);
    map['inicio'] = Variable<String>(inicio);
    map['zona'] = Variable<String>(zona);
    map['prioridad'] = Variable<int>(prioridad);
    map['estado'] = Variable<String>(estado);
    map['urgente'] = Variable<bool>(urgente);
    map['rep_tipo'] = Variable<String>(repTipo);
    map['rep_intervalo'] = Variable<int>(repIntervalo);
    map['rep_dias'] = Variable<String>(repDias);
    if (!nullToAbsent || pospuestoHasta != null) {
      map['pospuesto_hasta'] = Variable<int>(pospuestoHasta);
    }
    if (!nullToAbsent || categoriaId != null) {
      map['categoria_id'] = Variable<String>(categoriaId);
    }
    if (!nullToAbsent || listaId != null) {
      map['lista_id'] = Variable<String>(listaId);
    }
    map['orden'] = Variable<int>(orden);
    return map;
  }

  RecordatoriosCompanion toCompanion(bool nullToAbsent) {
    return RecordatoriosCompanion(
      id: Value(id),
      actualizado: Value(actualizado),
      borrado: borrado == null && nullToAbsent
          ? const Value.absent()
          : Value(borrado),
      titulo: Value(titulo),
      descripcion: Value(descripcion),
      fecha: Value(fecha),
      inicio: Value(inicio),
      zona: Value(zona),
      prioridad: Value(prioridad),
      estado: Value(estado),
      urgente: Value(urgente),
      repTipo: Value(repTipo),
      repIntervalo: Value(repIntervalo),
      repDias: Value(repDias),
      pospuestoHasta: pospuestoHasta == null && nullToAbsent
          ? const Value.absent()
          : Value(pospuestoHasta),
      categoriaId: categoriaId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoriaId),
      listaId: listaId == null && nullToAbsent
          ? const Value.absent()
          : Value(listaId),
      orden: Value(orden),
    );
  }

  factory Recordatorio.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Recordatorio(
      id: serializer.fromJson<String>(json['id']),
      actualizado: serializer.fromJson<int>(json['actualizado']),
      borrado: serializer.fromJson<int?>(json['borrado']),
      titulo: serializer.fromJson<String>(json['titulo']),
      descripcion: serializer.fromJson<String>(json['descripcion']),
      fecha: serializer.fromJson<String>(json['fecha']),
      inicio: serializer.fromJson<String>(json['inicio']),
      zona: serializer.fromJson<String>(json['zona']),
      prioridad: serializer.fromJson<int>(json['prioridad']),
      estado: serializer.fromJson<String>(json['estado']),
      urgente: serializer.fromJson<bool>(json['urgente']),
      repTipo: serializer.fromJson<String>(json['repTipo']),
      repIntervalo: serializer.fromJson<int>(json['repIntervalo']),
      repDias: serializer.fromJson<String>(json['repDias']),
      pospuestoHasta: serializer.fromJson<int?>(json['pospuestoHasta']),
      categoriaId: serializer.fromJson<String?>(json['categoriaId']),
      listaId: serializer.fromJson<String?>(json['listaId']),
      orden: serializer.fromJson<int>(json['orden']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'actualizado': serializer.toJson<int>(actualizado),
      'borrado': serializer.toJson<int?>(borrado),
      'titulo': serializer.toJson<String>(titulo),
      'descripcion': serializer.toJson<String>(descripcion),
      'fecha': serializer.toJson<String>(fecha),
      'inicio': serializer.toJson<String>(inicio),
      'zona': serializer.toJson<String>(zona),
      'prioridad': serializer.toJson<int>(prioridad),
      'estado': serializer.toJson<String>(estado),
      'urgente': serializer.toJson<bool>(urgente),
      'repTipo': serializer.toJson<String>(repTipo),
      'repIntervalo': serializer.toJson<int>(repIntervalo),
      'repDias': serializer.toJson<String>(repDias),
      'pospuestoHasta': serializer.toJson<int?>(pospuestoHasta),
      'categoriaId': serializer.toJson<String?>(categoriaId),
      'listaId': serializer.toJson<String?>(listaId),
      'orden': serializer.toJson<int>(orden),
    };
  }

  Recordatorio copyWith({
    String? id,
    int? actualizado,
    Value<int?> borrado = const Value.absent(),
    String? titulo,
    String? descripcion,
    String? fecha,
    String? inicio,
    String? zona,
    int? prioridad,
    String? estado,
    bool? urgente,
    String? repTipo,
    int? repIntervalo,
    String? repDias,
    Value<int?> pospuestoHasta = const Value.absent(),
    Value<String?> categoriaId = const Value.absent(),
    Value<String?> listaId = const Value.absent(),
    int? orden,
  }) => Recordatorio(
    id: id ?? this.id,
    actualizado: actualizado ?? this.actualizado,
    borrado: borrado.present ? borrado.value : this.borrado,
    titulo: titulo ?? this.titulo,
    descripcion: descripcion ?? this.descripcion,
    fecha: fecha ?? this.fecha,
    inicio: inicio ?? this.inicio,
    zona: zona ?? this.zona,
    prioridad: prioridad ?? this.prioridad,
    estado: estado ?? this.estado,
    urgente: urgente ?? this.urgente,
    repTipo: repTipo ?? this.repTipo,
    repIntervalo: repIntervalo ?? this.repIntervalo,
    repDias: repDias ?? this.repDias,
    pospuestoHasta: pospuestoHasta.present
        ? pospuestoHasta.value
        : this.pospuestoHasta,
    categoriaId: categoriaId.present ? categoriaId.value : this.categoriaId,
    listaId: listaId.present ? listaId.value : this.listaId,
    orden: orden ?? this.orden,
  );
  Recordatorio copyWithCompanion(RecordatoriosCompanion data) {
    return Recordatorio(
      id: data.id.present ? data.id.value : this.id,
      actualizado: data.actualizado.present
          ? data.actualizado.value
          : this.actualizado,
      borrado: data.borrado.present ? data.borrado.value : this.borrado,
      titulo: data.titulo.present ? data.titulo.value : this.titulo,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      inicio: data.inicio.present ? data.inicio.value : this.inicio,
      zona: data.zona.present ? data.zona.value : this.zona,
      prioridad: data.prioridad.present ? data.prioridad.value : this.prioridad,
      estado: data.estado.present ? data.estado.value : this.estado,
      urgente: data.urgente.present ? data.urgente.value : this.urgente,
      repTipo: data.repTipo.present ? data.repTipo.value : this.repTipo,
      repIntervalo: data.repIntervalo.present
          ? data.repIntervalo.value
          : this.repIntervalo,
      repDias: data.repDias.present ? data.repDias.value : this.repDias,
      pospuestoHasta: data.pospuestoHasta.present
          ? data.pospuestoHasta.value
          : this.pospuestoHasta,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      listaId: data.listaId.present ? data.listaId.value : this.listaId,
      orden: data.orden.present ? data.orden.value : this.orden,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Recordatorio(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('titulo: $titulo, ')
          ..write('descripcion: $descripcion, ')
          ..write('fecha: $fecha, ')
          ..write('inicio: $inicio, ')
          ..write('zona: $zona, ')
          ..write('prioridad: $prioridad, ')
          ..write('estado: $estado, ')
          ..write('urgente: $urgente, ')
          ..write('repTipo: $repTipo, ')
          ..write('repIntervalo: $repIntervalo, ')
          ..write('repDias: $repDias, ')
          ..write('pospuestoHasta: $pospuestoHasta, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('listaId: $listaId, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    actualizado,
    borrado,
    titulo,
    descripcion,
    fecha,
    inicio,
    zona,
    prioridad,
    estado,
    urgente,
    repTipo,
    repIntervalo,
    repDias,
    pospuestoHasta,
    categoriaId,
    listaId,
    orden,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Recordatorio &&
          other.id == this.id &&
          other.actualizado == this.actualizado &&
          other.borrado == this.borrado &&
          other.titulo == this.titulo &&
          other.descripcion == this.descripcion &&
          other.fecha == this.fecha &&
          other.inicio == this.inicio &&
          other.zona == this.zona &&
          other.prioridad == this.prioridad &&
          other.estado == this.estado &&
          other.urgente == this.urgente &&
          other.repTipo == this.repTipo &&
          other.repIntervalo == this.repIntervalo &&
          other.repDias == this.repDias &&
          other.pospuestoHasta == this.pospuestoHasta &&
          other.categoriaId == this.categoriaId &&
          other.listaId == this.listaId &&
          other.orden == this.orden);
}

class RecordatoriosCompanion extends UpdateCompanion<Recordatorio> {
  final Value<String> id;
  final Value<int> actualizado;
  final Value<int?> borrado;
  final Value<String> titulo;
  final Value<String> descripcion;
  final Value<String> fecha;
  final Value<String> inicio;
  final Value<String> zona;
  final Value<int> prioridad;
  final Value<String> estado;
  final Value<bool> urgente;
  final Value<String> repTipo;
  final Value<int> repIntervalo;
  final Value<String> repDias;
  final Value<int?> pospuestoHasta;
  final Value<String?> categoriaId;
  final Value<String?> listaId;
  final Value<int> orden;
  final Value<int> rowid;
  const RecordatoriosCompanion({
    this.id = const Value.absent(),
    this.actualizado = const Value.absent(),
    this.borrado = const Value.absent(),
    this.titulo = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.fecha = const Value.absent(),
    this.inicio = const Value.absent(),
    this.zona = const Value.absent(),
    this.prioridad = const Value.absent(),
    this.estado = const Value.absent(),
    this.urgente = const Value.absent(),
    this.repTipo = const Value.absent(),
    this.repIntervalo = const Value.absent(),
    this.repDias = const Value.absent(),
    this.pospuestoHasta = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.listaId = const Value.absent(),
    this.orden = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecordatoriosCompanion.insert({
    required String id,
    required int actualizado,
    this.borrado = const Value.absent(),
    required String titulo,
    this.descripcion = const Value.absent(),
    required String fecha,
    required String inicio,
    required String zona,
    this.prioridad = const Value.absent(),
    this.estado = const Value.absent(),
    this.urgente = const Value.absent(),
    this.repTipo = const Value.absent(),
    this.repIntervalo = const Value.absent(),
    this.repDias = const Value.absent(),
    this.pospuestoHasta = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.listaId = const Value.absent(),
    this.orden = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       actualizado = Value(actualizado),
       titulo = Value(titulo),
       fecha = Value(fecha),
       inicio = Value(inicio),
       zona = Value(zona);
  static Insertable<Recordatorio> custom({
    Expression<String>? id,
    Expression<int>? actualizado,
    Expression<int>? borrado,
    Expression<String>? titulo,
    Expression<String>? descripcion,
    Expression<String>? fecha,
    Expression<String>? inicio,
    Expression<String>? zona,
    Expression<int>? prioridad,
    Expression<String>? estado,
    Expression<bool>? urgente,
    Expression<String>? repTipo,
    Expression<int>? repIntervalo,
    Expression<String>? repDias,
    Expression<int>? pospuestoHasta,
    Expression<String>? categoriaId,
    Expression<String>? listaId,
    Expression<int>? orden,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (actualizado != null) 'actualizado': actualizado,
      if (borrado != null) 'borrado': borrado,
      if (titulo != null) 'titulo': titulo,
      if (descripcion != null) 'descripcion': descripcion,
      if (fecha != null) 'fecha': fecha,
      if (inicio != null) 'inicio': inicio,
      if (zona != null) 'zona': zona,
      if (prioridad != null) 'prioridad': prioridad,
      if (estado != null) 'estado': estado,
      if (urgente != null) 'urgente': urgente,
      if (repTipo != null) 'rep_tipo': repTipo,
      if (repIntervalo != null) 'rep_intervalo': repIntervalo,
      if (repDias != null) 'rep_dias': repDias,
      if (pospuestoHasta != null) 'pospuesto_hasta': pospuestoHasta,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (listaId != null) 'lista_id': listaId,
      if (orden != null) 'orden': orden,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecordatoriosCompanion copyWith({
    Value<String>? id,
    Value<int>? actualizado,
    Value<int?>? borrado,
    Value<String>? titulo,
    Value<String>? descripcion,
    Value<String>? fecha,
    Value<String>? inicio,
    Value<String>? zona,
    Value<int>? prioridad,
    Value<String>? estado,
    Value<bool>? urgente,
    Value<String>? repTipo,
    Value<int>? repIntervalo,
    Value<String>? repDias,
    Value<int?>? pospuestoHasta,
    Value<String?>? categoriaId,
    Value<String?>? listaId,
    Value<int>? orden,
    Value<int>? rowid,
  }) {
    return RecordatoriosCompanion(
      id: id ?? this.id,
      actualizado: actualizado ?? this.actualizado,
      borrado: borrado ?? this.borrado,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      fecha: fecha ?? this.fecha,
      inicio: inicio ?? this.inicio,
      zona: zona ?? this.zona,
      prioridad: prioridad ?? this.prioridad,
      estado: estado ?? this.estado,
      urgente: urgente ?? this.urgente,
      repTipo: repTipo ?? this.repTipo,
      repIntervalo: repIntervalo ?? this.repIntervalo,
      repDias: repDias ?? this.repDias,
      pospuestoHasta: pospuestoHasta ?? this.pospuestoHasta,
      categoriaId: categoriaId ?? this.categoriaId,
      listaId: listaId ?? this.listaId,
      orden: orden ?? this.orden,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (actualizado.present) {
      map['actualizado'] = Variable<int>(actualizado.value);
    }
    if (borrado.present) {
      map['borrado'] = Variable<int>(borrado.value);
    }
    if (titulo.present) {
      map['titulo'] = Variable<String>(titulo.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<String>(fecha.value);
    }
    if (inicio.present) {
      map['inicio'] = Variable<String>(inicio.value);
    }
    if (zona.present) {
      map['zona'] = Variable<String>(zona.value);
    }
    if (prioridad.present) {
      map['prioridad'] = Variable<int>(prioridad.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (urgente.present) {
      map['urgente'] = Variable<bool>(urgente.value);
    }
    if (repTipo.present) {
      map['rep_tipo'] = Variable<String>(repTipo.value);
    }
    if (repIntervalo.present) {
      map['rep_intervalo'] = Variable<int>(repIntervalo.value);
    }
    if (repDias.present) {
      map['rep_dias'] = Variable<String>(repDias.value);
    }
    if (pospuestoHasta.present) {
      map['pospuesto_hasta'] = Variable<int>(pospuestoHasta.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<String>(categoriaId.value);
    }
    if (listaId.present) {
      map['lista_id'] = Variable<String>(listaId.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecordatoriosCompanion(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('titulo: $titulo, ')
          ..write('descripcion: $descripcion, ')
          ..write('fecha: $fecha, ')
          ..write('inicio: $inicio, ')
          ..write('zona: $zona, ')
          ..write('prioridad: $prioridad, ')
          ..write('estado: $estado, ')
          ..write('urgente: $urgente, ')
          ..write('repTipo: $repTipo, ')
          ..write('repIntervalo: $repIntervalo, ')
          ..write('repDias: $repDias, ')
          ..write('pospuestoHasta: $pospuestoHasta, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('listaId: $listaId, ')
          ..write('orden: $orden, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OcurrenciasTable extends Ocurrencias
    with TableInfo<$OcurrenciasTable, Ocurrencia> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OcurrenciasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoMeta = const VerificationMeta(
    'actualizado',
  );
  @override
  late final GeneratedColumn<int> actualizado = GeneratedColumn<int>(
    'actualizado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _borradoMeta = const VerificationMeta(
    'borrado',
  );
  @override
  late final GeneratedColumn<int> borrado = GeneratedColumn<int>(
    'borrado',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordatorioIdMeta = const VerificationMeta(
    'recordatorioId',
  );
  @override
  late final GeneratedColumn<String> recordatorioId = GeneratedColumn<String>(
    'recordatorio_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<String> fecha = GeneratedColumn<String>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resultadoMeta = const VerificationMeta(
    'resultado',
  );
  @override
  late final GeneratedColumn<String> resultado = GeneratedColumn<String>(
    'resultado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    actualizado,
    borrado,
    recordatorioId,
    fecha,
    resultado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ocurrencias';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ocurrencia> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('actualizado')) {
      context.handle(
        _actualizadoMeta,
        actualizado.isAcceptableOrUnknown(
          data['actualizado']!,
          _actualizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoMeta);
    }
    if (data.containsKey('borrado')) {
      context.handle(
        _borradoMeta,
        borrado.isAcceptableOrUnknown(data['borrado']!, _borradoMeta),
      );
    }
    if (data.containsKey('recordatorio_id')) {
      context.handle(
        _recordatorioIdMeta,
        recordatorioId.isAcceptableOrUnknown(
          data['recordatorio_id']!,
          _recordatorioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordatorioIdMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('resultado')) {
      context.handle(
        _resultadoMeta,
        resultado.isAcceptableOrUnknown(data['resultado']!, _resultadoMeta),
      );
    } else if (isInserting) {
      context.missing(_resultadoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Ocurrencia map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ocurrencia(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      actualizado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actualizado'],
      )!,
      borrado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}borrado'],
      ),
      recordatorioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recordatorio_id'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha'],
      )!,
      resultado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resultado'],
      )!,
    );
  }

  @override
  $OcurrenciasTable createAlias(String alias) {
    return $OcurrenciasTable(attachedDatabase, alias);
  }
}

class Ocurrencia extends DataClass implements Insertable<Ocurrencia> {
  final String id;
  final int actualizado;
  final int? borrado;
  final String recordatorioId;
  final String fecha;

  /// "completada" o "incumplida".
  final String resultado;
  const Ocurrencia({
    required this.id,
    required this.actualizado,
    this.borrado,
    required this.recordatorioId,
    required this.fecha,
    required this.resultado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['actualizado'] = Variable<int>(actualizado);
    if (!nullToAbsent || borrado != null) {
      map['borrado'] = Variable<int>(borrado);
    }
    map['recordatorio_id'] = Variable<String>(recordatorioId);
    map['fecha'] = Variable<String>(fecha);
    map['resultado'] = Variable<String>(resultado);
    return map;
  }

  OcurrenciasCompanion toCompanion(bool nullToAbsent) {
    return OcurrenciasCompanion(
      id: Value(id),
      actualizado: Value(actualizado),
      borrado: borrado == null && nullToAbsent
          ? const Value.absent()
          : Value(borrado),
      recordatorioId: Value(recordatorioId),
      fecha: Value(fecha),
      resultado: Value(resultado),
    );
  }

  factory Ocurrencia.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ocurrencia(
      id: serializer.fromJson<String>(json['id']),
      actualizado: serializer.fromJson<int>(json['actualizado']),
      borrado: serializer.fromJson<int?>(json['borrado']),
      recordatorioId: serializer.fromJson<String>(json['recordatorioId']),
      fecha: serializer.fromJson<String>(json['fecha']),
      resultado: serializer.fromJson<String>(json['resultado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'actualizado': serializer.toJson<int>(actualizado),
      'borrado': serializer.toJson<int?>(borrado),
      'recordatorioId': serializer.toJson<String>(recordatorioId),
      'fecha': serializer.toJson<String>(fecha),
      'resultado': serializer.toJson<String>(resultado),
    };
  }

  Ocurrencia copyWith({
    String? id,
    int? actualizado,
    Value<int?> borrado = const Value.absent(),
    String? recordatorioId,
    String? fecha,
    String? resultado,
  }) => Ocurrencia(
    id: id ?? this.id,
    actualizado: actualizado ?? this.actualizado,
    borrado: borrado.present ? borrado.value : this.borrado,
    recordatorioId: recordatorioId ?? this.recordatorioId,
    fecha: fecha ?? this.fecha,
    resultado: resultado ?? this.resultado,
  );
  Ocurrencia copyWithCompanion(OcurrenciasCompanion data) {
    return Ocurrencia(
      id: data.id.present ? data.id.value : this.id,
      actualizado: data.actualizado.present
          ? data.actualizado.value
          : this.actualizado,
      borrado: data.borrado.present ? data.borrado.value : this.borrado,
      recordatorioId: data.recordatorioId.present
          ? data.recordatorioId.value
          : this.recordatorioId,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      resultado: data.resultado.present ? data.resultado.value : this.resultado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ocurrencia(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('recordatorioId: $recordatorioId, ')
          ..write('fecha: $fecha, ')
          ..write('resultado: $resultado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, actualizado, borrado, recordatorioId, fecha, resultado);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ocurrencia &&
          other.id == this.id &&
          other.actualizado == this.actualizado &&
          other.borrado == this.borrado &&
          other.recordatorioId == this.recordatorioId &&
          other.fecha == this.fecha &&
          other.resultado == this.resultado);
}

class OcurrenciasCompanion extends UpdateCompanion<Ocurrencia> {
  final Value<String> id;
  final Value<int> actualizado;
  final Value<int?> borrado;
  final Value<String> recordatorioId;
  final Value<String> fecha;
  final Value<String> resultado;
  final Value<int> rowid;
  const OcurrenciasCompanion({
    this.id = const Value.absent(),
    this.actualizado = const Value.absent(),
    this.borrado = const Value.absent(),
    this.recordatorioId = const Value.absent(),
    this.fecha = const Value.absent(),
    this.resultado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OcurrenciasCompanion.insert({
    required String id,
    required int actualizado,
    this.borrado = const Value.absent(),
    required String recordatorioId,
    required String fecha,
    required String resultado,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       actualizado = Value(actualizado),
       recordatorioId = Value(recordatorioId),
       fecha = Value(fecha),
       resultado = Value(resultado);
  static Insertable<Ocurrencia> custom({
    Expression<String>? id,
    Expression<int>? actualizado,
    Expression<int>? borrado,
    Expression<String>? recordatorioId,
    Expression<String>? fecha,
    Expression<String>? resultado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (actualizado != null) 'actualizado': actualizado,
      if (borrado != null) 'borrado': borrado,
      if (recordatorioId != null) 'recordatorio_id': recordatorioId,
      if (fecha != null) 'fecha': fecha,
      if (resultado != null) 'resultado': resultado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OcurrenciasCompanion copyWith({
    Value<String>? id,
    Value<int>? actualizado,
    Value<int?>? borrado,
    Value<String>? recordatorioId,
    Value<String>? fecha,
    Value<String>? resultado,
    Value<int>? rowid,
  }) {
    return OcurrenciasCompanion(
      id: id ?? this.id,
      actualizado: actualizado ?? this.actualizado,
      borrado: borrado ?? this.borrado,
      recordatorioId: recordatorioId ?? this.recordatorioId,
      fecha: fecha ?? this.fecha,
      resultado: resultado ?? this.resultado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (actualizado.present) {
      map['actualizado'] = Variable<int>(actualizado.value);
    }
    if (borrado.present) {
      map['borrado'] = Variable<int>(borrado.value);
    }
    if (recordatorioId.present) {
      map['recordatorio_id'] = Variable<String>(recordatorioId.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<String>(fecha.value);
    }
    if (resultado.present) {
      map['resultado'] = Variable<String>(resultado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OcurrenciasCompanion(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('recordatorioId: $recordatorioId, ')
          ..write('fecha: $fecha, ')
          ..write('resultado: $resultado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SubtareasTable extends Subtareas
    with TableInfo<$SubtareasTable, Subtarea> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubtareasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoMeta = const VerificationMeta(
    'actualizado',
  );
  @override
  late final GeneratedColumn<int> actualizado = GeneratedColumn<int>(
    'actualizado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _borradoMeta = const VerificationMeta(
    'borrado',
  );
  @override
  late final GeneratedColumn<int> borrado = GeneratedColumn<int>(
    'borrado',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordatorioIdMeta = const VerificationMeta(
    'recordatorioId',
  );
  @override
  late final GeneratedColumn<String> recordatorioId = GeneratedColumn<String>(
    'recordatorio_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _textoMeta = const VerificationMeta('texto');
  @override
  late final GeneratedColumn<String> texto = GeneratedColumn<String>(
    'texto',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hechaMeta = const VerificationMeta('hecha');
  @override
  late final GeneratedColumn<bool> hecha = GeneratedColumn<bool>(
    'hecha',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hecha" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    actualizado,
    borrado,
    recordatorioId,
    texto,
    hecha,
    orden,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subtareas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Subtarea> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('actualizado')) {
      context.handle(
        _actualizadoMeta,
        actualizado.isAcceptableOrUnknown(
          data['actualizado']!,
          _actualizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoMeta);
    }
    if (data.containsKey('borrado')) {
      context.handle(
        _borradoMeta,
        borrado.isAcceptableOrUnknown(data['borrado']!, _borradoMeta),
      );
    }
    if (data.containsKey('recordatorio_id')) {
      context.handle(
        _recordatorioIdMeta,
        recordatorioId.isAcceptableOrUnknown(
          data['recordatorio_id']!,
          _recordatorioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordatorioIdMeta);
    }
    if (data.containsKey('texto')) {
      context.handle(
        _textoMeta,
        texto.isAcceptableOrUnknown(data['texto']!, _textoMeta),
      );
    } else if (isInserting) {
      context.missing(_textoMeta);
    }
    if (data.containsKey('hecha')) {
      context.handle(
        _hechaMeta,
        hecha.isAcceptableOrUnknown(data['hecha']!, _hechaMeta),
      );
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Subtarea map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Subtarea(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      actualizado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actualizado'],
      )!,
      borrado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}borrado'],
      ),
      recordatorioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recordatorio_id'],
      )!,
      texto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}texto'],
      )!,
      hecha: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hecha'],
      )!,
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
    );
  }

  @override
  $SubtareasTable createAlias(String alias) {
    return $SubtareasTable(attachedDatabase, alias);
  }
}

class Subtarea extends DataClass implements Insertable<Subtarea> {
  final String id;
  final int actualizado;
  final int? borrado;
  final String recordatorioId;
  final String texto;
  final bool hecha;
  final int orden;
  const Subtarea({
    required this.id,
    required this.actualizado,
    this.borrado,
    required this.recordatorioId,
    required this.texto,
    required this.hecha,
    required this.orden,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['actualizado'] = Variable<int>(actualizado);
    if (!nullToAbsent || borrado != null) {
      map['borrado'] = Variable<int>(borrado);
    }
    map['recordatorio_id'] = Variable<String>(recordatorioId);
    map['texto'] = Variable<String>(texto);
    map['hecha'] = Variable<bool>(hecha);
    map['orden'] = Variable<int>(orden);
    return map;
  }

  SubtareasCompanion toCompanion(bool nullToAbsent) {
    return SubtareasCompanion(
      id: Value(id),
      actualizado: Value(actualizado),
      borrado: borrado == null && nullToAbsent
          ? const Value.absent()
          : Value(borrado),
      recordatorioId: Value(recordatorioId),
      texto: Value(texto),
      hecha: Value(hecha),
      orden: Value(orden),
    );
  }

  factory Subtarea.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Subtarea(
      id: serializer.fromJson<String>(json['id']),
      actualizado: serializer.fromJson<int>(json['actualizado']),
      borrado: serializer.fromJson<int?>(json['borrado']),
      recordatorioId: serializer.fromJson<String>(json['recordatorioId']),
      texto: serializer.fromJson<String>(json['texto']),
      hecha: serializer.fromJson<bool>(json['hecha']),
      orden: serializer.fromJson<int>(json['orden']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'actualizado': serializer.toJson<int>(actualizado),
      'borrado': serializer.toJson<int?>(borrado),
      'recordatorioId': serializer.toJson<String>(recordatorioId),
      'texto': serializer.toJson<String>(texto),
      'hecha': serializer.toJson<bool>(hecha),
      'orden': serializer.toJson<int>(orden),
    };
  }

  Subtarea copyWith({
    String? id,
    int? actualizado,
    Value<int?> borrado = const Value.absent(),
    String? recordatorioId,
    String? texto,
    bool? hecha,
    int? orden,
  }) => Subtarea(
    id: id ?? this.id,
    actualizado: actualizado ?? this.actualizado,
    borrado: borrado.present ? borrado.value : this.borrado,
    recordatorioId: recordatorioId ?? this.recordatorioId,
    texto: texto ?? this.texto,
    hecha: hecha ?? this.hecha,
    orden: orden ?? this.orden,
  );
  Subtarea copyWithCompanion(SubtareasCompanion data) {
    return Subtarea(
      id: data.id.present ? data.id.value : this.id,
      actualizado: data.actualizado.present
          ? data.actualizado.value
          : this.actualizado,
      borrado: data.borrado.present ? data.borrado.value : this.borrado,
      recordatorioId: data.recordatorioId.present
          ? data.recordatorioId.value
          : this.recordatorioId,
      texto: data.texto.present ? data.texto.value : this.texto,
      hecha: data.hecha.present ? data.hecha.value : this.hecha,
      orden: data.orden.present ? data.orden.value : this.orden,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Subtarea(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('recordatorioId: $recordatorioId, ')
          ..write('texto: $texto, ')
          ..write('hecha: $hecha, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    actualizado,
    borrado,
    recordatorioId,
    texto,
    hecha,
    orden,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Subtarea &&
          other.id == this.id &&
          other.actualizado == this.actualizado &&
          other.borrado == this.borrado &&
          other.recordatorioId == this.recordatorioId &&
          other.texto == this.texto &&
          other.hecha == this.hecha &&
          other.orden == this.orden);
}

class SubtareasCompanion extends UpdateCompanion<Subtarea> {
  final Value<String> id;
  final Value<int> actualizado;
  final Value<int?> borrado;
  final Value<String> recordatorioId;
  final Value<String> texto;
  final Value<bool> hecha;
  final Value<int> orden;
  final Value<int> rowid;
  const SubtareasCompanion({
    this.id = const Value.absent(),
    this.actualizado = const Value.absent(),
    this.borrado = const Value.absent(),
    this.recordatorioId = const Value.absent(),
    this.texto = const Value.absent(),
    this.hecha = const Value.absent(),
    this.orden = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SubtareasCompanion.insert({
    required String id,
    required int actualizado,
    this.borrado = const Value.absent(),
    required String recordatorioId,
    required String texto,
    this.hecha = const Value.absent(),
    this.orden = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       actualizado = Value(actualizado),
       recordatorioId = Value(recordatorioId),
       texto = Value(texto);
  static Insertable<Subtarea> custom({
    Expression<String>? id,
    Expression<int>? actualizado,
    Expression<int>? borrado,
    Expression<String>? recordatorioId,
    Expression<String>? texto,
    Expression<bool>? hecha,
    Expression<int>? orden,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (actualizado != null) 'actualizado': actualizado,
      if (borrado != null) 'borrado': borrado,
      if (recordatorioId != null) 'recordatorio_id': recordatorioId,
      if (texto != null) 'texto': texto,
      if (hecha != null) 'hecha': hecha,
      if (orden != null) 'orden': orden,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SubtareasCompanion copyWith({
    Value<String>? id,
    Value<int>? actualizado,
    Value<int?>? borrado,
    Value<String>? recordatorioId,
    Value<String>? texto,
    Value<bool>? hecha,
    Value<int>? orden,
    Value<int>? rowid,
  }) {
    return SubtareasCompanion(
      id: id ?? this.id,
      actualizado: actualizado ?? this.actualizado,
      borrado: borrado ?? this.borrado,
      recordatorioId: recordatorioId ?? this.recordatorioId,
      texto: texto ?? this.texto,
      hecha: hecha ?? this.hecha,
      orden: orden ?? this.orden,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (actualizado.present) {
      map['actualizado'] = Variable<int>(actualizado.value);
    }
    if (borrado.present) {
      map['borrado'] = Variable<int>(borrado.value);
    }
    if (recordatorioId.present) {
      map['recordatorio_id'] = Variable<String>(recordatorioId.value);
    }
    if (texto.present) {
      map['texto'] = Variable<String>(texto.value);
    }
    if (hecha.present) {
      map['hecha'] = Variable<bool>(hecha.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubtareasCompanion(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('recordatorioId: $recordatorioId, ')
          ..write('texto: $texto, ')
          ..write('hecha: $hecha, ')
          ..write('orden: $orden, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AdjuntosTable extends Adjuntos with TableInfo<$AdjuntosTable, Adjunto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdjuntosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoMeta = const VerificationMeta(
    'actualizado',
  );
  @override
  late final GeneratedColumn<int> actualizado = GeneratedColumn<int>(
    'actualizado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _borradoMeta = const VerificationMeta(
    'borrado',
  );
  @override
  late final GeneratedColumn<int> borrado = GeneratedColumn<int>(
    'borrado',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordatorioIdMeta = const VerificationMeta(
    'recordatorioId',
  );
  @override
  late final GeneratedColumn<String> recordatorioId = GeneratedColumn<String>(
    'recordatorio_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contenidoMeta = const VerificationMeta(
    'contenido',
  );
  @override
  late final GeneratedColumn<Uint8List> contenido = GeneratedColumn<Uint8List>(
    'contenido',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    actualizado,
    borrado,
    recordatorioId,
    nombre,
    contenido,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'adjuntos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Adjunto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('actualizado')) {
      context.handle(
        _actualizadoMeta,
        actualizado.isAcceptableOrUnknown(
          data['actualizado']!,
          _actualizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoMeta);
    }
    if (data.containsKey('borrado')) {
      context.handle(
        _borradoMeta,
        borrado.isAcceptableOrUnknown(data['borrado']!, _borradoMeta),
      );
    }
    if (data.containsKey('recordatorio_id')) {
      context.handle(
        _recordatorioIdMeta,
        recordatorioId.isAcceptableOrUnknown(
          data['recordatorio_id']!,
          _recordatorioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordatorioIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('contenido')) {
      context.handle(
        _contenidoMeta,
        contenido.isAcceptableOrUnknown(data['contenido']!, _contenidoMeta),
      );
    } else if (isInserting) {
      context.missing(_contenidoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Adjunto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Adjunto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      actualizado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actualizado'],
      )!,
      borrado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}borrado'],
      ),
      recordatorioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recordatorio_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      contenido: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}contenido'],
      )!,
    );
  }

  @override
  $AdjuntosTable createAlias(String alias) {
    return $AdjuntosTable(attachedDatabase, alias);
  }
}

class Adjunto extends DataClass implements Insertable<Adjunto> {
  final String id;
  final int actualizado;
  final int? borrado;
  final String recordatorioId;
  final String nombre;
  final Uint8List contenido;
  const Adjunto({
    required this.id,
    required this.actualizado,
    this.borrado,
    required this.recordatorioId,
    required this.nombre,
    required this.contenido,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['actualizado'] = Variable<int>(actualizado);
    if (!nullToAbsent || borrado != null) {
      map['borrado'] = Variable<int>(borrado);
    }
    map['recordatorio_id'] = Variable<String>(recordatorioId);
    map['nombre'] = Variable<String>(nombre);
    map['contenido'] = Variable<Uint8List>(contenido);
    return map;
  }

  AdjuntosCompanion toCompanion(bool nullToAbsent) {
    return AdjuntosCompanion(
      id: Value(id),
      actualizado: Value(actualizado),
      borrado: borrado == null && nullToAbsent
          ? const Value.absent()
          : Value(borrado),
      recordatorioId: Value(recordatorioId),
      nombre: Value(nombre),
      contenido: Value(contenido),
    );
  }

  factory Adjunto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Adjunto(
      id: serializer.fromJson<String>(json['id']),
      actualizado: serializer.fromJson<int>(json['actualizado']),
      borrado: serializer.fromJson<int?>(json['borrado']),
      recordatorioId: serializer.fromJson<String>(json['recordatorioId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      contenido: serializer.fromJson<Uint8List>(json['contenido']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'actualizado': serializer.toJson<int>(actualizado),
      'borrado': serializer.toJson<int?>(borrado),
      'recordatorioId': serializer.toJson<String>(recordatorioId),
      'nombre': serializer.toJson<String>(nombre),
      'contenido': serializer.toJson<Uint8List>(contenido),
    };
  }

  Adjunto copyWith({
    String? id,
    int? actualizado,
    Value<int?> borrado = const Value.absent(),
    String? recordatorioId,
    String? nombre,
    Uint8List? contenido,
  }) => Adjunto(
    id: id ?? this.id,
    actualizado: actualizado ?? this.actualizado,
    borrado: borrado.present ? borrado.value : this.borrado,
    recordatorioId: recordatorioId ?? this.recordatorioId,
    nombre: nombre ?? this.nombre,
    contenido: contenido ?? this.contenido,
  );
  Adjunto copyWithCompanion(AdjuntosCompanion data) {
    return Adjunto(
      id: data.id.present ? data.id.value : this.id,
      actualizado: data.actualizado.present
          ? data.actualizado.value
          : this.actualizado,
      borrado: data.borrado.present ? data.borrado.value : this.borrado,
      recordatorioId: data.recordatorioId.present
          ? data.recordatorioId.value
          : this.recordatorioId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      contenido: data.contenido.present ? data.contenido.value : this.contenido,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Adjunto(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('recordatorioId: $recordatorioId, ')
          ..write('nombre: $nombre, ')
          ..write('contenido: $contenido')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    actualizado,
    borrado,
    recordatorioId,
    nombre,
    $driftBlobEquality.hash(contenido),
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Adjunto &&
          other.id == this.id &&
          other.actualizado == this.actualizado &&
          other.borrado == this.borrado &&
          other.recordatorioId == this.recordatorioId &&
          other.nombre == this.nombre &&
          $driftBlobEquality.equals(other.contenido, this.contenido));
}

class AdjuntosCompanion extends UpdateCompanion<Adjunto> {
  final Value<String> id;
  final Value<int> actualizado;
  final Value<int?> borrado;
  final Value<String> recordatorioId;
  final Value<String> nombre;
  final Value<Uint8List> contenido;
  final Value<int> rowid;
  const AdjuntosCompanion({
    this.id = const Value.absent(),
    this.actualizado = const Value.absent(),
    this.borrado = const Value.absent(),
    this.recordatorioId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.contenido = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AdjuntosCompanion.insert({
    required String id,
    required int actualizado,
    this.borrado = const Value.absent(),
    required String recordatorioId,
    required String nombre,
    required Uint8List contenido,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       actualizado = Value(actualizado),
       recordatorioId = Value(recordatorioId),
       nombre = Value(nombre),
       contenido = Value(contenido);
  static Insertable<Adjunto> custom({
    Expression<String>? id,
    Expression<int>? actualizado,
    Expression<int>? borrado,
    Expression<String>? recordatorioId,
    Expression<String>? nombre,
    Expression<Uint8List>? contenido,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (actualizado != null) 'actualizado': actualizado,
      if (borrado != null) 'borrado': borrado,
      if (recordatorioId != null) 'recordatorio_id': recordatorioId,
      if (nombre != null) 'nombre': nombre,
      if (contenido != null) 'contenido': contenido,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AdjuntosCompanion copyWith({
    Value<String>? id,
    Value<int>? actualizado,
    Value<int?>? borrado,
    Value<String>? recordatorioId,
    Value<String>? nombre,
    Value<Uint8List>? contenido,
    Value<int>? rowid,
  }) {
    return AdjuntosCompanion(
      id: id ?? this.id,
      actualizado: actualizado ?? this.actualizado,
      borrado: borrado ?? this.borrado,
      recordatorioId: recordatorioId ?? this.recordatorioId,
      nombre: nombre ?? this.nombre,
      contenido: contenido ?? this.contenido,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (actualizado.present) {
      map['actualizado'] = Variable<int>(actualizado.value);
    }
    if (borrado.present) {
      map['borrado'] = Variable<int>(borrado.value);
    }
    if (recordatorioId.present) {
      map['recordatorio_id'] = Variable<String>(recordatorioId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (contenido.present) {
      map['contenido'] = Variable<Uint8List>(contenido.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdjuntosCompanion(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('recordatorioId: $recordatorioId, ')
          ..write('nombre: $nombre, ')
          ..write('contenido: $contenido, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriasTable extends Categorias
    with TableInfo<$CategoriasTable, Categoria> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoMeta = const VerificationMeta(
    'actualizado',
  );
  @override
  late final GeneratedColumn<int> actualizado = GeneratedColumn<int>(
    'actualizado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _borradoMeta = const VerificationMeta(
    'borrado',
  );
  @override
  late final GeneratedColumn<int> borrado = GeneratedColumn<int>(
    'borrado',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    actualizado,
    borrado,
    nombre,
    color,
    icono,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categorias';
  @override
  VerificationContext validateIntegrity(
    Insertable<Categoria> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('actualizado')) {
      context.handle(
        _actualizadoMeta,
        actualizado.isAcceptableOrUnknown(
          data['actualizado']!,
          _actualizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoMeta);
    }
    if (data.containsKey('borrado')) {
      context.handle(
        _borradoMeta,
        borrado.isAcceptableOrUnknown(data['borrado']!, _borradoMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    } else if (isInserting) {
      context.missing(_iconoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Categoria map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Categoria(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      actualizado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actualizado'],
      )!,
      borrado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}borrado'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      )!,
    );
  }

  @override
  $CategoriasTable createAlias(String alias) {
    return $CategoriasTable(attachedDatabase, alias);
  }
}

class Categoria extends DataClass implements Insertable<Categoria> {
  final String id;
  final int actualizado;
  final int? borrado;
  final String nombre;
  final int color;
  final String icono;
  const Categoria({
    required this.id,
    required this.actualizado,
    this.borrado,
    required this.nombre,
    required this.color,
    required this.icono,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['actualizado'] = Variable<int>(actualizado);
    if (!nullToAbsent || borrado != null) {
      map['borrado'] = Variable<int>(borrado);
    }
    map['nombre'] = Variable<String>(nombre);
    map['color'] = Variable<int>(color);
    map['icono'] = Variable<String>(icono);
    return map;
  }

  CategoriasCompanion toCompanion(bool nullToAbsent) {
    return CategoriasCompanion(
      id: Value(id),
      actualizado: Value(actualizado),
      borrado: borrado == null && nullToAbsent
          ? const Value.absent()
          : Value(borrado),
      nombre: Value(nombre),
      color: Value(color),
      icono: Value(icono),
    );
  }

  factory Categoria.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Categoria(
      id: serializer.fromJson<String>(json['id']),
      actualizado: serializer.fromJson<int>(json['actualizado']),
      borrado: serializer.fromJson<int?>(json['borrado']),
      nombre: serializer.fromJson<String>(json['nombre']),
      color: serializer.fromJson<int>(json['color']),
      icono: serializer.fromJson<String>(json['icono']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'actualizado': serializer.toJson<int>(actualizado),
      'borrado': serializer.toJson<int?>(borrado),
      'nombre': serializer.toJson<String>(nombre),
      'color': serializer.toJson<int>(color),
      'icono': serializer.toJson<String>(icono),
    };
  }

  Categoria copyWith({
    String? id,
    int? actualizado,
    Value<int?> borrado = const Value.absent(),
    String? nombre,
    int? color,
    String? icono,
  }) => Categoria(
    id: id ?? this.id,
    actualizado: actualizado ?? this.actualizado,
    borrado: borrado.present ? borrado.value : this.borrado,
    nombre: nombre ?? this.nombre,
    color: color ?? this.color,
    icono: icono ?? this.icono,
  );
  Categoria copyWithCompanion(CategoriasCompanion data) {
    return Categoria(
      id: data.id.present ? data.id.value : this.id,
      actualizado: data.actualizado.present
          ? data.actualizado.value
          : this.actualizado,
      borrado: data.borrado.present ? data.borrado.value : this.borrado,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      color: data.color.present ? data.color.value : this.color,
      icono: data.icono.present ? data.icono.value : this.icono,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Categoria(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('nombre: $nombre, ')
          ..write('color: $color, ')
          ..write('icono: $icono')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, actualizado, borrado, nombre, color, icono);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Categoria &&
          other.id == this.id &&
          other.actualizado == this.actualizado &&
          other.borrado == this.borrado &&
          other.nombre == this.nombre &&
          other.color == this.color &&
          other.icono == this.icono);
}

class CategoriasCompanion extends UpdateCompanion<Categoria> {
  final Value<String> id;
  final Value<int> actualizado;
  final Value<int?> borrado;
  final Value<String> nombre;
  final Value<int> color;
  final Value<String> icono;
  final Value<int> rowid;
  const CategoriasCompanion({
    this.id = const Value.absent(),
    this.actualizado = const Value.absent(),
    this.borrado = const Value.absent(),
    this.nombre = const Value.absent(),
    this.color = const Value.absent(),
    this.icono = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriasCompanion.insert({
    required String id,
    required int actualizado,
    this.borrado = const Value.absent(),
    required String nombre,
    required int color,
    required String icono,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       actualizado = Value(actualizado),
       nombre = Value(nombre),
       color = Value(color),
       icono = Value(icono);
  static Insertable<Categoria> custom({
    Expression<String>? id,
    Expression<int>? actualizado,
    Expression<int>? borrado,
    Expression<String>? nombre,
    Expression<int>? color,
    Expression<String>? icono,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (actualizado != null) 'actualizado': actualizado,
      if (borrado != null) 'borrado': borrado,
      if (nombre != null) 'nombre': nombre,
      if (color != null) 'color': color,
      if (icono != null) 'icono': icono,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriasCompanion copyWith({
    Value<String>? id,
    Value<int>? actualizado,
    Value<int?>? borrado,
    Value<String>? nombre,
    Value<int>? color,
    Value<String>? icono,
    Value<int>? rowid,
  }) {
    return CategoriasCompanion(
      id: id ?? this.id,
      actualizado: actualizado ?? this.actualizado,
      borrado: borrado ?? this.borrado,
      nombre: nombre ?? this.nombre,
      color: color ?? this.color,
      icono: icono ?? this.icono,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (actualizado.present) {
      map['actualizado'] = Variable<int>(actualizado.value);
    }
    if (borrado.present) {
      map['borrado'] = Variable<int>(borrado.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriasCompanion(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('nombre: $nombre, ')
          ..write('color: $color, ')
          ..write('icono: $icono, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EtiquetasTable extends Etiquetas
    with TableInfo<$EtiquetasTable, Etiqueta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EtiquetasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoMeta = const VerificationMeta(
    'actualizado',
  );
  @override
  late final GeneratedColumn<int> actualizado = GeneratedColumn<int>(
    'actualizado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _borradoMeta = const VerificationMeta(
    'borrado',
  );
  @override
  late final GeneratedColumn<int> borrado = GeneratedColumn<int>(
    'borrado',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, actualizado, borrado, nombre];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'etiquetas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Etiqueta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('actualizado')) {
      context.handle(
        _actualizadoMeta,
        actualizado.isAcceptableOrUnknown(
          data['actualizado']!,
          _actualizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoMeta);
    }
    if (data.containsKey('borrado')) {
      context.handle(
        _borradoMeta,
        borrado.isAcceptableOrUnknown(data['borrado']!, _borradoMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Etiqueta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Etiqueta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      actualizado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actualizado'],
      )!,
      borrado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}borrado'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
    );
  }

  @override
  $EtiquetasTable createAlias(String alias) {
    return $EtiquetasTable(attachedDatabase, alias);
  }
}

class Etiqueta extends DataClass implements Insertable<Etiqueta> {
  final String id;
  final int actualizado;
  final int? borrado;
  final String nombre;
  const Etiqueta({
    required this.id,
    required this.actualizado,
    this.borrado,
    required this.nombre,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['actualizado'] = Variable<int>(actualizado);
    if (!nullToAbsent || borrado != null) {
      map['borrado'] = Variable<int>(borrado);
    }
    map['nombre'] = Variable<String>(nombre);
    return map;
  }

  EtiquetasCompanion toCompanion(bool nullToAbsent) {
    return EtiquetasCompanion(
      id: Value(id),
      actualizado: Value(actualizado),
      borrado: borrado == null && nullToAbsent
          ? const Value.absent()
          : Value(borrado),
      nombre: Value(nombre),
    );
  }

  factory Etiqueta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Etiqueta(
      id: serializer.fromJson<String>(json['id']),
      actualizado: serializer.fromJson<int>(json['actualizado']),
      borrado: serializer.fromJson<int?>(json['borrado']),
      nombre: serializer.fromJson<String>(json['nombre']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'actualizado': serializer.toJson<int>(actualizado),
      'borrado': serializer.toJson<int?>(borrado),
      'nombre': serializer.toJson<String>(nombre),
    };
  }

  Etiqueta copyWith({
    String? id,
    int? actualizado,
    Value<int?> borrado = const Value.absent(),
    String? nombre,
  }) => Etiqueta(
    id: id ?? this.id,
    actualizado: actualizado ?? this.actualizado,
    borrado: borrado.present ? borrado.value : this.borrado,
    nombre: nombre ?? this.nombre,
  );
  Etiqueta copyWithCompanion(EtiquetasCompanion data) {
    return Etiqueta(
      id: data.id.present ? data.id.value : this.id,
      actualizado: data.actualizado.present
          ? data.actualizado.value
          : this.actualizado,
      borrado: data.borrado.present ? data.borrado.value : this.borrado,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Etiqueta(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('nombre: $nombre')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, actualizado, borrado, nombre);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Etiqueta &&
          other.id == this.id &&
          other.actualizado == this.actualizado &&
          other.borrado == this.borrado &&
          other.nombre == this.nombre);
}

class EtiquetasCompanion extends UpdateCompanion<Etiqueta> {
  final Value<String> id;
  final Value<int> actualizado;
  final Value<int?> borrado;
  final Value<String> nombre;
  final Value<int> rowid;
  const EtiquetasCompanion({
    this.id = const Value.absent(),
    this.actualizado = const Value.absent(),
    this.borrado = const Value.absent(),
    this.nombre = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EtiquetasCompanion.insert({
    required String id,
    required int actualizado,
    this.borrado = const Value.absent(),
    required String nombre,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       actualizado = Value(actualizado),
       nombre = Value(nombre);
  static Insertable<Etiqueta> custom({
    Expression<String>? id,
    Expression<int>? actualizado,
    Expression<int>? borrado,
    Expression<String>? nombre,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (actualizado != null) 'actualizado': actualizado,
      if (borrado != null) 'borrado': borrado,
      if (nombre != null) 'nombre': nombre,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EtiquetasCompanion copyWith({
    Value<String>? id,
    Value<int>? actualizado,
    Value<int?>? borrado,
    Value<String>? nombre,
    Value<int>? rowid,
  }) {
    return EtiquetasCompanion(
      id: id ?? this.id,
      actualizado: actualizado ?? this.actualizado,
      borrado: borrado ?? this.borrado,
      nombre: nombre ?? this.nombre,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (actualizado.present) {
      map['actualizado'] = Variable<int>(actualizado.value);
    }
    if (borrado.present) {
      map['borrado'] = Variable<int>(borrado.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EtiquetasCompanion(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('nombre: $nombre, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EtiquetasDeRecordatorioTable extends EtiquetasDeRecordatorio
    with TableInfo<$EtiquetasDeRecordatorioTable, EtiquetasDeRecordatorioData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EtiquetasDeRecordatorioTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoMeta = const VerificationMeta(
    'actualizado',
  );
  @override
  late final GeneratedColumn<int> actualizado = GeneratedColumn<int>(
    'actualizado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _borradoMeta = const VerificationMeta(
    'borrado',
  );
  @override
  late final GeneratedColumn<int> borrado = GeneratedColumn<int>(
    'borrado',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordatorioIdMeta = const VerificationMeta(
    'recordatorioId',
  );
  @override
  late final GeneratedColumn<String> recordatorioId = GeneratedColumn<String>(
    'recordatorio_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _etiquetaIdMeta = const VerificationMeta(
    'etiquetaId',
  );
  @override
  late final GeneratedColumn<String> etiquetaId = GeneratedColumn<String>(
    'etiqueta_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    actualizado,
    borrado,
    recordatorioId,
    etiquetaId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'etiquetas_de_recordatorio';
  @override
  VerificationContext validateIntegrity(
    Insertable<EtiquetasDeRecordatorioData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('actualizado')) {
      context.handle(
        _actualizadoMeta,
        actualizado.isAcceptableOrUnknown(
          data['actualizado']!,
          _actualizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoMeta);
    }
    if (data.containsKey('borrado')) {
      context.handle(
        _borradoMeta,
        borrado.isAcceptableOrUnknown(data['borrado']!, _borradoMeta),
      );
    }
    if (data.containsKey('recordatorio_id')) {
      context.handle(
        _recordatorioIdMeta,
        recordatorioId.isAcceptableOrUnknown(
          data['recordatorio_id']!,
          _recordatorioIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordatorioIdMeta);
    }
    if (data.containsKey('etiqueta_id')) {
      context.handle(
        _etiquetaIdMeta,
        etiquetaId.isAcceptableOrUnknown(data['etiqueta_id']!, _etiquetaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_etiquetaIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EtiquetasDeRecordatorioData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EtiquetasDeRecordatorioData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      actualizado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actualizado'],
      )!,
      borrado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}borrado'],
      ),
      recordatorioId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recordatorio_id'],
      )!,
      etiquetaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etiqueta_id'],
      )!,
    );
  }

  @override
  $EtiquetasDeRecordatorioTable createAlias(String alias) {
    return $EtiquetasDeRecordatorioTable(attachedDatabase, alias);
  }
}

class EtiquetasDeRecordatorioData extends DataClass
    implements Insertable<EtiquetasDeRecordatorioData> {
  final String id;
  final int actualizado;
  final int? borrado;
  final String recordatorioId;
  final String etiquetaId;
  const EtiquetasDeRecordatorioData({
    required this.id,
    required this.actualizado,
    this.borrado,
    required this.recordatorioId,
    required this.etiquetaId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['actualizado'] = Variable<int>(actualizado);
    if (!nullToAbsent || borrado != null) {
      map['borrado'] = Variable<int>(borrado);
    }
    map['recordatorio_id'] = Variable<String>(recordatorioId);
    map['etiqueta_id'] = Variable<String>(etiquetaId);
    return map;
  }

  EtiquetasDeRecordatorioCompanion toCompanion(bool nullToAbsent) {
    return EtiquetasDeRecordatorioCompanion(
      id: Value(id),
      actualizado: Value(actualizado),
      borrado: borrado == null && nullToAbsent
          ? const Value.absent()
          : Value(borrado),
      recordatorioId: Value(recordatorioId),
      etiquetaId: Value(etiquetaId),
    );
  }

  factory EtiquetasDeRecordatorioData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EtiquetasDeRecordatorioData(
      id: serializer.fromJson<String>(json['id']),
      actualizado: serializer.fromJson<int>(json['actualizado']),
      borrado: serializer.fromJson<int?>(json['borrado']),
      recordatorioId: serializer.fromJson<String>(json['recordatorioId']),
      etiquetaId: serializer.fromJson<String>(json['etiquetaId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'actualizado': serializer.toJson<int>(actualizado),
      'borrado': serializer.toJson<int?>(borrado),
      'recordatorioId': serializer.toJson<String>(recordatorioId),
      'etiquetaId': serializer.toJson<String>(etiquetaId),
    };
  }

  EtiquetasDeRecordatorioData copyWith({
    String? id,
    int? actualizado,
    Value<int?> borrado = const Value.absent(),
    String? recordatorioId,
    String? etiquetaId,
  }) => EtiquetasDeRecordatorioData(
    id: id ?? this.id,
    actualizado: actualizado ?? this.actualizado,
    borrado: borrado.present ? borrado.value : this.borrado,
    recordatorioId: recordatorioId ?? this.recordatorioId,
    etiquetaId: etiquetaId ?? this.etiquetaId,
  );
  EtiquetasDeRecordatorioData copyWithCompanion(
    EtiquetasDeRecordatorioCompanion data,
  ) {
    return EtiquetasDeRecordatorioData(
      id: data.id.present ? data.id.value : this.id,
      actualizado: data.actualizado.present
          ? data.actualizado.value
          : this.actualizado,
      borrado: data.borrado.present ? data.borrado.value : this.borrado,
      recordatorioId: data.recordatorioId.present
          ? data.recordatorioId.value
          : this.recordatorioId,
      etiquetaId: data.etiquetaId.present
          ? data.etiquetaId.value
          : this.etiquetaId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EtiquetasDeRecordatorioData(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('recordatorioId: $recordatorioId, ')
          ..write('etiquetaId: $etiquetaId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, actualizado, borrado, recordatorioId, etiquetaId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EtiquetasDeRecordatorioData &&
          other.id == this.id &&
          other.actualizado == this.actualizado &&
          other.borrado == this.borrado &&
          other.recordatorioId == this.recordatorioId &&
          other.etiquetaId == this.etiquetaId);
}

class EtiquetasDeRecordatorioCompanion
    extends UpdateCompanion<EtiquetasDeRecordatorioData> {
  final Value<String> id;
  final Value<int> actualizado;
  final Value<int?> borrado;
  final Value<String> recordatorioId;
  final Value<String> etiquetaId;
  final Value<int> rowid;
  const EtiquetasDeRecordatorioCompanion({
    this.id = const Value.absent(),
    this.actualizado = const Value.absent(),
    this.borrado = const Value.absent(),
    this.recordatorioId = const Value.absent(),
    this.etiquetaId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EtiquetasDeRecordatorioCompanion.insert({
    required String id,
    required int actualizado,
    this.borrado = const Value.absent(),
    required String recordatorioId,
    required String etiquetaId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       actualizado = Value(actualizado),
       recordatorioId = Value(recordatorioId),
       etiquetaId = Value(etiquetaId);
  static Insertable<EtiquetasDeRecordatorioData> custom({
    Expression<String>? id,
    Expression<int>? actualizado,
    Expression<int>? borrado,
    Expression<String>? recordatorioId,
    Expression<String>? etiquetaId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (actualizado != null) 'actualizado': actualizado,
      if (borrado != null) 'borrado': borrado,
      if (recordatorioId != null) 'recordatorio_id': recordatorioId,
      if (etiquetaId != null) 'etiqueta_id': etiquetaId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EtiquetasDeRecordatorioCompanion copyWith({
    Value<String>? id,
    Value<int>? actualizado,
    Value<int?>? borrado,
    Value<String>? recordatorioId,
    Value<String>? etiquetaId,
    Value<int>? rowid,
  }) {
    return EtiquetasDeRecordatorioCompanion(
      id: id ?? this.id,
      actualizado: actualizado ?? this.actualizado,
      borrado: borrado ?? this.borrado,
      recordatorioId: recordatorioId ?? this.recordatorioId,
      etiquetaId: etiquetaId ?? this.etiquetaId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (actualizado.present) {
      map['actualizado'] = Variable<int>(actualizado.value);
    }
    if (borrado.present) {
      map['borrado'] = Variable<int>(borrado.value);
    }
    if (recordatorioId.present) {
      map['recordatorio_id'] = Variable<String>(recordatorioId.value);
    }
    if (etiquetaId.present) {
      map['etiqueta_id'] = Variable<String>(etiquetaId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EtiquetasDeRecordatorioCompanion(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('recordatorioId: $recordatorioId, ')
          ..write('etiquetaId: $etiquetaId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ListasTable extends Listas with TableInfo<$ListasTable, Lista> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoMeta = const VerificationMeta(
    'actualizado',
  );
  @override
  late final GeneratedColumn<int> actualizado = GeneratedColumn<int>(
    'actualizado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _borradoMeta = const VerificationMeta(
    'borrado',
  );
  @override
  late final GeneratedColumn<int> borrado = GeneratedColumn<int>(
    'borrado',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, actualizado, borrado, nombre];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Lista> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('actualizado')) {
      context.handle(
        _actualizadoMeta,
        actualizado.isAcceptableOrUnknown(
          data['actualizado']!,
          _actualizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actualizadoMeta);
    }
    if (data.containsKey('borrado')) {
      context.handle(
        _borradoMeta,
        borrado.isAcceptableOrUnknown(data['borrado']!, _borradoMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Lista map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Lista(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      actualizado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actualizado'],
      )!,
      borrado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}borrado'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
    );
  }

  @override
  $ListasTable createAlias(String alias) {
    return $ListasTable(attachedDatabase, alias);
  }
}

class Lista extends DataClass implements Insertable<Lista> {
  final String id;
  final int actualizado;
  final int? borrado;
  final String nombre;
  const Lista({
    required this.id,
    required this.actualizado,
    this.borrado,
    required this.nombre,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['actualizado'] = Variable<int>(actualizado);
    if (!nullToAbsent || borrado != null) {
      map['borrado'] = Variable<int>(borrado);
    }
    map['nombre'] = Variable<String>(nombre);
    return map;
  }

  ListasCompanion toCompanion(bool nullToAbsent) {
    return ListasCompanion(
      id: Value(id),
      actualizado: Value(actualizado),
      borrado: borrado == null && nullToAbsent
          ? const Value.absent()
          : Value(borrado),
      nombre: Value(nombre),
    );
  }

  factory Lista.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Lista(
      id: serializer.fromJson<String>(json['id']),
      actualizado: serializer.fromJson<int>(json['actualizado']),
      borrado: serializer.fromJson<int?>(json['borrado']),
      nombre: serializer.fromJson<String>(json['nombre']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'actualizado': serializer.toJson<int>(actualizado),
      'borrado': serializer.toJson<int?>(borrado),
      'nombre': serializer.toJson<String>(nombre),
    };
  }

  Lista copyWith({
    String? id,
    int? actualizado,
    Value<int?> borrado = const Value.absent(),
    String? nombre,
  }) => Lista(
    id: id ?? this.id,
    actualizado: actualizado ?? this.actualizado,
    borrado: borrado.present ? borrado.value : this.borrado,
    nombre: nombre ?? this.nombre,
  );
  Lista copyWithCompanion(ListasCompanion data) {
    return Lista(
      id: data.id.present ? data.id.value : this.id,
      actualizado: data.actualizado.present
          ? data.actualizado.value
          : this.actualizado,
      borrado: data.borrado.present ? data.borrado.value : this.borrado,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Lista(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('nombre: $nombre')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, actualizado, borrado, nombre);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Lista &&
          other.id == this.id &&
          other.actualizado == this.actualizado &&
          other.borrado == this.borrado &&
          other.nombre == this.nombre);
}

class ListasCompanion extends UpdateCompanion<Lista> {
  final Value<String> id;
  final Value<int> actualizado;
  final Value<int?> borrado;
  final Value<String> nombre;
  final Value<int> rowid;
  const ListasCompanion({
    this.id = const Value.absent(),
    this.actualizado = const Value.absent(),
    this.borrado = const Value.absent(),
    this.nombre = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ListasCompanion.insert({
    required String id,
    required int actualizado,
    this.borrado = const Value.absent(),
    required String nombre,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       actualizado = Value(actualizado),
       nombre = Value(nombre);
  static Insertable<Lista> custom({
    Expression<String>? id,
    Expression<int>? actualizado,
    Expression<int>? borrado,
    Expression<String>? nombre,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (actualizado != null) 'actualizado': actualizado,
      if (borrado != null) 'borrado': borrado,
      if (nombre != null) 'nombre': nombre,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ListasCompanion copyWith({
    Value<String>? id,
    Value<int>? actualizado,
    Value<int?>? borrado,
    Value<String>? nombre,
    Value<int>? rowid,
  }) {
    return ListasCompanion(
      id: id ?? this.id,
      actualizado: actualizado ?? this.actualizado,
      borrado: borrado ?? this.borrado,
      nombre: nombre ?? this.nombre,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (actualizado.present) {
      map['actualizado'] = Variable<int>(actualizado.value);
    }
    if (borrado.present) {
      map['borrado'] = Variable<int>(borrado.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListasCompanion(')
          ..write('id: $id, ')
          ..write('actualizado: $actualizado, ')
          ..write('borrado: $borrado, ')
          ..write('nombre: $nombre, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AjustesTable extends Ajustes with TableInfo<$AjustesTable, Ajuste> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AjustesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _claveMeta = const VerificationMeta('clave');
  @override
  late final GeneratedColumn<String> clave = GeneratedColumn<String>(
    'clave',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [clave, valor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ajustes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ajuste> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('clave')) {
      context.handle(
        _claveMeta,
        clave.isAcceptableOrUnknown(data['clave']!, _claveMeta),
      );
    } else if (isInserting) {
      context.missing(_claveMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {clave};
  @override
  Ajuste map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ajuste(
      clave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clave'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valor'],
      )!,
    );
  }

  @override
  $AjustesTable createAlias(String alias) {
    return $AjustesTable(attachedDatabase, alias);
  }
}

class Ajuste extends DataClass implements Insertable<Ajuste> {
  final String clave;
  final String valor;
  const Ajuste({required this.clave, required this.valor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['clave'] = Variable<String>(clave);
    map['valor'] = Variable<String>(valor);
    return map;
  }

  AjustesCompanion toCompanion(bool nullToAbsent) {
    return AjustesCompanion(clave: Value(clave), valor: Value(valor));
  }

  factory Ajuste.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ajuste(
      clave: serializer.fromJson<String>(json['clave']),
      valor: serializer.fromJson<String>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'clave': serializer.toJson<String>(clave),
      'valor': serializer.toJson<String>(valor),
    };
  }

  Ajuste copyWith({String? clave, String? valor}) =>
      Ajuste(clave: clave ?? this.clave, valor: valor ?? this.valor);
  Ajuste copyWithCompanion(AjustesCompanion data) {
    return Ajuste(
      clave: data.clave.present ? data.clave.value : this.clave,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ajuste(')
          ..write('clave: $clave, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(clave, valor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ajuste &&
          other.clave == this.clave &&
          other.valor == this.valor);
}

class AjustesCompanion extends UpdateCompanion<Ajuste> {
  final Value<String> clave;
  final Value<String> valor;
  final Value<int> rowid;
  const AjustesCompanion({
    this.clave = const Value.absent(),
    this.valor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AjustesCompanion.insert({
    required String clave,
    required String valor,
    this.rowid = const Value.absent(),
  }) : clave = Value(clave),
       valor = Value(valor);
  static Insertable<Ajuste> custom({
    Expression<String>? clave,
    Expression<String>? valor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (clave != null) 'clave': clave,
      if (valor != null) 'valor': valor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AjustesCompanion copyWith({
    Value<String>? clave,
    Value<String>? valor,
    Value<int>? rowid,
  }) {
    return AjustesCompanion(
      clave: clave ?? this.clave,
      valor: valor ?? this.valor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (clave.present) {
      map['clave'] = Variable<String>(clave.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AjustesCompanion(')
          ..write('clave: $clave, ')
          ..write('valor: $valor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$BaseDatos extends GeneratedDatabase {
  _$BaseDatos(QueryExecutor e) : super(e);
  $BaseDatosManager get managers => $BaseDatosManager(this);
  late final $RecordatoriosTable recordatorios = $RecordatoriosTable(this);
  late final $OcurrenciasTable ocurrencias = $OcurrenciasTable(this);
  late final $SubtareasTable subtareas = $SubtareasTable(this);
  late final $AdjuntosTable adjuntos = $AdjuntosTable(this);
  late final $CategoriasTable categorias = $CategoriasTable(this);
  late final $EtiquetasTable etiquetas = $EtiquetasTable(this);
  late final $EtiquetasDeRecordatorioTable etiquetasDeRecordatorio =
      $EtiquetasDeRecordatorioTable(this);
  late final $ListasTable listas = $ListasTable(this);
  late final $AjustesTable ajustes = $AjustesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    recordatorios,
    ocurrencias,
    subtareas,
    adjuntos,
    categorias,
    etiquetas,
    etiquetasDeRecordatorio,
    listas,
    ajustes,
  ];
}

typedef $$RecordatoriosTableCreateCompanionBuilder =
    RecordatoriosCompanion Function({
      required String id,
      required int actualizado,
      Value<int?> borrado,
      required String titulo,
      Value<String> descripcion,
      required String fecha,
      required String inicio,
      required String zona,
      Value<int> prioridad,
      Value<String> estado,
      Value<bool> urgente,
      Value<String> repTipo,
      Value<int> repIntervalo,
      Value<String> repDias,
      Value<int?> pospuestoHasta,
      Value<String?> categoriaId,
      Value<String?> listaId,
      Value<int> orden,
      Value<int> rowid,
    });
typedef $$RecordatoriosTableUpdateCompanionBuilder =
    RecordatoriosCompanion Function({
      Value<String> id,
      Value<int> actualizado,
      Value<int?> borrado,
      Value<String> titulo,
      Value<String> descripcion,
      Value<String> fecha,
      Value<String> inicio,
      Value<String> zona,
      Value<int> prioridad,
      Value<String> estado,
      Value<bool> urgente,
      Value<String> repTipo,
      Value<int> repIntervalo,
      Value<String> repDias,
      Value<int?> pospuestoHasta,
      Value<String?> categoriaId,
      Value<String?> listaId,
      Value<int> orden,
      Value<int> rowid,
    });

class $$RecordatoriosTableFilterComposer
    extends Composer<_$BaseDatos, $RecordatoriosTable> {
  $$RecordatoriosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inicio => $composableBuilder(
    column: $table.inicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get zona => $composableBuilder(
    column: $table.zona,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get prioridad => $composableBuilder(
    column: $table.prioridad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get urgente => $composableBuilder(
    column: $table.urgente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repTipo => $composableBuilder(
    column: $table.repTipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repIntervalo => $composableBuilder(
    column: $table.repIntervalo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get repDias => $composableBuilder(
    column: $table.repDias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pospuestoHasta => $composableBuilder(
    column: $table.pospuestoHasta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoriaId => $composableBuilder(
    column: $table.categoriaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get listaId => $composableBuilder(
    column: $table.listaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecordatoriosTableOrderingComposer
    extends Composer<_$BaseDatos, $RecordatoriosTable> {
  $$RecordatoriosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inicio => $composableBuilder(
    column: $table.inicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get zona => $composableBuilder(
    column: $table.zona,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get prioridad => $composableBuilder(
    column: $table.prioridad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get urgente => $composableBuilder(
    column: $table.urgente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repTipo => $composableBuilder(
    column: $table.repTipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repIntervalo => $composableBuilder(
    column: $table.repIntervalo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repDias => $composableBuilder(
    column: $table.repDias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pospuestoHasta => $composableBuilder(
    column: $table.pospuestoHasta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoriaId => $composableBuilder(
    column: $table.categoriaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get listaId => $composableBuilder(
    column: $table.listaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecordatoriosTableAnnotationComposer
    extends Composer<_$BaseDatos, $RecordatoriosTable> {
  $$RecordatoriosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => column,
  );

  GeneratedColumn<int> get borrado =>
      $composableBuilder(column: $table.borrado, builder: (column) => column);

  GeneratedColumn<String> get titulo =>
      $composableBuilder(column: $table.titulo, builder: (column) => column);

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<String> get inicio =>
      $composableBuilder(column: $table.inicio, builder: (column) => column);

  GeneratedColumn<String> get zona =>
      $composableBuilder(column: $table.zona, builder: (column) => column);

  GeneratedColumn<int> get prioridad =>
      $composableBuilder(column: $table.prioridad, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<bool> get urgente =>
      $composableBuilder(column: $table.urgente, builder: (column) => column);

  GeneratedColumn<String> get repTipo =>
      $composableBuilder(column: $table.repTipo, builder: (column) => column);

  GeneratedColumn<int> get repIntervalo => $composableBuilder(
    column: $table.repIntervalo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get repDias =>
      $composableBuilder(column: $table.repDias, builder: (column) => column);

  GeneratedColumn<int> get pospuestoHasta => $composableBuilder(
    column: $table.pospuestoHasta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get categoriaId => $composableBuilder(
    column: $table.categoriaId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get listaId =>
      $composableBuilder(column: $table.listaId, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);
}

class $$RecordatoriosTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $RecordatoriosTable,
          Recordatorio,
          $$RecordatoriosTableFilterComposer,
          $$RecordatoriosTableOrderingComposer,
          $$RecordatoriosTableAnnotationComposer,
          $$RecordatoriosTableCreateCompanionBuilder,
          $$RecordatoriosTableUpdateCompanionBuilder,
          (
            Recordatorio,
            BaseReferences<_$BaseDatos, $RecordatoriosTable, Recordatorio>,
          ),
          Recordatorio,
          PrefetchHooks Function()
        > {
  $$RecordatoriosTableTableManager(_$BaseDatos db, $RecordatoriosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecordatoriosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecordatoriosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecordatoriosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> actualizado = const Value.absent(),
                Value<int?> borrado = const Value.absent(),
                Value<String> titulo = const Value.absent(),
                Value<String> descripcion = const Value.absent(),
                Value<String> fecha = const Value.absent(),
                Value<String> inicio = const Value.absent(),
                Value<String> zona = const Value.absent(),
                Value<int> prioridad = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<bool> urgente = const Value.absent(),
                Value<String> repTipo = const Value.absent(),
                Value<int> repIntervalo = const Value.absent(),
                Value<String> repDias = const Value.absent(),
                Value<int?> pospuestoHasta = const Value.absent(),
                Value<String?> categoriaId = const Value.absent(),
                Value<String?> listaId = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecordatoriosCompanion(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                titulo: titulo,
                descripcion: descripcion,
                fecha: fecha,
                inicio: inicio,
                zona: zona,
                prioridad: prioridad,
                estado: estado,
                urgente: urgente,
                repTipo: repTipo,
                repIntervalo: repIntervalo,
                repDias: repDias,
                pospuestoHasta: pospuestoHasta,
                categoriaId: categoriaId,
                listaId: listaId,
                orden: orden,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int actualizado,
                Value<int?> borrado = const Value.absent(),
                required String titulo,
                Value<String> descripcion = const Value.absent(),
                required String fecha,
                required String inicio,
                required String zona,
                Value<int> prioridad = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<bool> urgente = const Value.absent(),
                Value<String> repTipo = const Value.absent(),
                Value<int> repIntervalo = const Value.absent(),
                Value<String> repDias = const Value.absent(),
                Value<int?> pospuestoHasta = const Value.absent(),
                Value<String?> categoriaId = const Value.absent(),
                Value<String?> listaId = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecordatoriosCompanion.insert(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                titulo: titulo,
                descripcion: descripcion,
                fecha: fecha,
                inicio: inicio,
                zona: zona,
                prioridad: prioridad,
                estado: estado,
                urgente: urgente,
                repTipo: repTipo,
                repIntervalo: repIntervalo,
                repDias: repDias,
                pospuestoHasta: pospuestoHasta,
                categoriaId: categoriaId,
                listaId: listaId,
                orden: orden,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecordatoriosTable, Recordatorio>(table),
                  BaseReferences<
                    _$BaseDatos,
                    $RecordatoriosTable,
                    Recordatorio
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecordatoriosTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $RecordatoriosTable,
      Recordatorio,
      $$RecordatoriosTableFilterComposer,
      $$RecordatoriosTableOrderingComposer,
      $$RecordatoriosTableAnnotationComposer,
      $$RecordatoriosTableCreateCompanionBuilder,
      $$RecordatoriosTableUpdateCompanionBuilder,
      (
        Recordatorio,
        BaseReferences<_$BaseDatos, $RecordatoriosTable, Recordatorio>,
      ),
      Recordatorio,
      PrefetchHooks Function()
    >;
typedef $$OcurrenciasTableCreateCompanionBuilder =
    OcurrenciasCompanion Function({
      required String id,
      required int actualizado,
      Value<int?> borrado,
      required String recordatorioId,
      required String fecha,
      required String resultado,
      Value<int> rowid,
    });
typedef $$OcurrenciasTableUpdateCompanionBuilder =
    OcurrenciasCompanion Function({
      Value<String> id,
      Value<int> actualizado,
      Value<int?> borrado,
      Value<String> recordatorioId,
      Value<String> fecha,
      Value<String> resultado,
      Value<int> rowid,
    });

class $$OcurrenciasTableFilterComposer
    extends Composer<_$BaseDatos, $OcurrenciasTable> {
  $$OcurrenciasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resultado => $composableBuilder(
    column: $table.resultado,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OcurrenciasTableOrderingComposer
    extends Composer<_$BaseDatos, $OcurrenciasTable> {
  $$OcurrenciasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resultado => $composableBuilder(
    column: $table.resultado,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OcurrenciasTableAnnotationComposer
    extends Composer<_$BaseDatos, $OcurrenciasTable> {
  $$OcurrenciasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => column,
  );

  GeneratedColumn<int> get borrado =>
      $composableBuilder(column: $table.borrado, builder: (column) => column);

  GeneratedColumn<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<String> get resultado =>
      $composableBuilder(column: $table.resultado, builder: (column) => column);
}

class $$OcurrenciasTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $OcurrenciasTable,
          Ocurrencia,
          $$OcurrenciasTableFilterComposer,
          $$OcurrenciasTableOrderingComposer,
          $$OcurrenciasTableAnnotationComposer,
          $$OcurrenciasTableCreateCompanionBuilder,
          $$OcurrenciasTableUpdateCompanionBuilder,
          (
            Ocurrencia,
            BaseReferences<_$BaseDatos, $OcurrenciasTable, Ocurrencia>,
          ),
          Ocurrencia,
          PrefetchHooks Function()
        > {
  $$OcurrenciasTableTableManager(_$BaseDatos db, $OcurrenciasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OcurrenciasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OcurrenciasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OcurrenciasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> actualizado = const Value.absent(),
                Value<int?> borrado = const Value.absent(),
                Value<String> recordatorioId = const Value.absent(),
                Value<String> fecha = const Value.absent(),
                Value<String> resultado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OcurrenciasCompanion(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                recordatorioId: recordatorioId,
                fecha: fecha,
                resultado: resultado,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int actualizado,
                Value<int?> borrado = const Value.absent(),
                required String recordatorioId,
                required String fecha,
                required String resultado,
                Value<int> rowid = const Value.absent(),
              }) => OcurrenciasCompanion.insert(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                recordatorioId: recordatorioId,
                fecha: fecha,
                resultado: resultado,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OcurrenciasTable, Ocurrencia>(table),
                  BaseReferences<_$BaseDatos, $OcurrenciasTable, Ocurrencia>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OcurrenciasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $OcurrenciasTable,
      Ocurrencia,
      $$OcurrenciasTableFilterComposer,
      $$OcurrenciasTableOrderingComposer,
      $$OcurrenciasTableAnnotationComposer,
      $$OcurrenciasTableCreateCompanionBuilder,
      $$OcurrenciasTableUpdateCompanionBuilder,
      (Ocurrencia, BaseReferences<_$BaseDatos, $OcurrenciasTable, Ocurrencia>),
      Ocurrencia,
      PrefetchHooks Function()
    >;
typedef $$SubtareasTableCreateCompanionBuilder = SubtareasCompanion Function({
  required String id,
  required int actualizado,
  Value<int?> borrado,
  required String recordatorioId,
  required String texto,
  Value<bool> hecha,
  Value<int> orden,
  Value<int> rowid,
});
typedef $$SubtareasTableUpdateCompanionBuilder = SubtareasCompanion Function({
  Value<String> id,
  Value<int> actualizado,
  Value<int?> borrado,
  Value<String> recordatorioId,
  Value<String> texto,
  Value<bool> hecha,
  Value<int> orden,
  Value<int> rowid,
});

class $$SubtareasTableFilterComposer
    extends Composer<_$BaseDatos, $SubtareasTable> {
  $$SubtareasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get texto => $composableBuilder(
    column: $table.texto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hecha => $composableBuilder(
    column: $table.hecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SubtareasTableOrderingComposer
    extends Composer<_$BaseDatos, $SubtareasTable> {
  $$SubtareasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get texto => $composableBuilder(
    column: $table.texto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hecha => $composableBuilder(
    column: $table.hecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SubtareasTableAnnotationComposer
    extends Composer<_$BaseDatos, $SubtareasTable> {
  $$SubtareasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => column,
  );

  GeneratedColumn<int> get borrado =>
      $composableBuilder(column: $table.borrado, builder: (column) => column);

  GeneratedColumn<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get texto =>
      $composableBuilder(column: $table.texto, builder: (column) => column);

  GeneratedColumn<bool> get hecha =>
      $composableBuilder(column: $table.hecha, builder: (column) => column);

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);
}

class $$SubtareasTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $SubtareasTable,
          Subtarea,
          $$SubtareasTableFilterComposer,
          $$SubtareasTableOrderingComposer,
          $$SubtareasTableAnnotationComposer,
          $$SubtareasTableCreateCompanionBuilder,
          $$SubtareasTableUpdateCompanionBuilder,
          (Subtarea, BaseReferences<_$BaseDatos, $SubtareasTable, Subtarea>),
          Subtarea,
          PrefetchHooks Function()
        > {
  $$SubtareasTableTableManager(_$BaseDatos db, $SubtareasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SubtareasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SubtareasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SubtareasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> actualizado = const Value.absent(),
                Value<int?> borrado = const Value.absent(),
                Value<String> recordatorioId = const Value.absent(),
                Value<String> texto = const Value.absent(),
                Value<bool> hecha = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubtareasCompanion(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                recordatorioId: recordatorioId,
                texto: texto,
                hecha: hecha,
                orden: orden,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int actualizado,
                Value<int?> borrado = const Value.absent(),
                required String recordatorioId,
                required String texto,
                Value<bool> hecha = const Value.absent(),
                Value<int> orden = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SubtareasCompanion.insert(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                recordatorioId: recordatorioId,
                texto: texto,
                hecha: hecha,
                orden: orden,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SubtareasTable, Subtarea>(table),
                  BaseReferences<_$BaseDatos, $SubtareasTable, Subtarea>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SubtareasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $SubtareasTable,
      Subtarea,
      $$SubtareasTableFilterComposer,
      $$SubtareasTableOrderingComposer,
      $$SubtareasTableAnnotationComposer,
      $$SubtareasTableCreateCompanionBuilder,
      $$SubtareasTableUpdateCompanionBuilder,
      (Subtarea, BaseReferences<_$BaseDatos, $SubtareasTable, Subtarea>),
      Subtarea,
      PrefetchHooks Function()
    >;
typedef $$AdjuntosTableCreateCompanionBuilder = AdjuntosCompanion Function({
  required String id,
  required int actualizado,
  Value<int?> borrado,
  required String recordatorioId,
  required String nombre,
  required Uint8List contenido,
  Value<int> rowid,
});
typedef $$AdjuntosTableUpdateCompanionBuilder = AdjuntosCompanion Function({
  Value<String> id,
  Value<int> actualizado,
  Value<int?> borrado,
  Value<String> recordatorioId,
  Value<String> nombre,
  Value<Uint8List> contenido,
  Value<int> rowid,
});

class $$AdjuntosTableFilterComposer
    extends Composer<_$BaseDatos, $AdjuntosTable> {
  $$AdjuntosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get contenido => $composableBuilder(
    column: $table.contenido,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AdjuntosTableOrderingComposer
    extends Composer<_$BaseDatos, $AdjuntosTable> {
  $$AdjuntosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get contenido => $composableBuilder(
    column: $table.contenido,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AdjuntosTableAnnotationComposer
    extends Composer<_$BaseDatos, $AdjuntosTable> {
  $$AdjuntosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => column,
  );

  GeneratedColumn<int> get borrado =>
      $composableBuilder(column: $table.borrado, builder: (column) => column);

  GeneratedColumn<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<Uint8List> get contenido =>
      $composableBuilder(column: $table.contenido, builder: (column) => column);
}

class $$AdjuntosTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $AdjuntosTable,
          Adjunto,
          $$AdjuntosTableFilterComposer,
          $$AdjuntosTableOrderingComposer,
          $$AdjuntosTableAnnotationComposer,
          $$AdjuntosTableCreateCompanionBuilder,
          $$AdjuntosTableUpdateCompanionBuilder,
          (Adjunto, BaseReferences<_$BaseDatos, $AdjuntosTable, Adjunto>),
          Adjunto,
          PrefetchHooks Function()
        > {
  $$AdjuntosTableTableManager(_$BaseDatos db, $AdjuntosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AdjuntosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AdjuntosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AdjuntosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> actualizado = const Value.absent(),
                Value<int?> borrado = const Value.absent(),
                Value<String> recordatorioId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<Uint8List> contenido = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AdjuntosCompanion(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                recordatorioId: recordatorioId,
                nombre: nombre,
                contenido: contenido,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int actualizado,
                Value<int?> borrado = const Value.absent(),
                required String recordatorioId,
                required String nombre,
                required Uint8List contenido,
                Value<int> rowid = const Value.absent(),
              }) => AdjuntosCompanion.insert(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                recordatorioId: recordatorioId,
                nombre: nombre,
                contenido: contenido,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AdjuntosTable, Adjunto>(table),
                  BaseReferences<_$BaseDatos, $AdjuntosTable, Adjunto>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AdjuntosTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $AdjuntosTable,
      Adjunto,
      $$AdjuntosTableFilterComposer,
      $$AdjuntosTableOrderingComposer,
      $$AdjuntosTableAnnotationComposer,
      $$AdjuntosTableCreateCompanionBuilder,
      $$AdjuntosTableUpdateCompanionBuilder,
      (Adjunto, BaseReferences<_$BaseDatos, $AdjuntosTable, Adjunto>),
      Adjunto,
      PrefetchHooks Function()
    >;
typedef $$CategoriasTableCreateCompanionBuilder = CategoriasCompanion Function({
  required String id,
  required int actualizado,
  Value<int?> borrado,
  required String nombre,
  required int color,
  required String icono,
  Value<int> rowid,
});
typedef $$CategoriasTableUpdateCompanionBuilder = CategoriasCompanion Function({
  Value<String> id,
  Value<int> actualizado,
  Value<int?> borrado,
  Value<String> nombre,
  Value<int> color,
  Value<String> icono,
  Value<int> rowid,
});

class $$CategoriasTableFilterComposer
    extends Composer<_$BaseDatos, $CategoriasTable> {
  $$CategoriasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategoriasTableOrderingComposer
    extends Composer<_$BaseDatos, $CategoriasTable> {
  $$CategoriasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriasTableAnnotationComposer
    extends Composer<_$BaseDatos, $CategoriasTable> {
  $$CategoriasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => column,
  );

  GeneratedColumn<int> get borrado =>
      $composableBuilder(column: $table.borrado, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);
}

class $$CategoriasTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $CategoriasTable,
          Categoria,
          $$CategoriasTableFilterComposer,
          $$CategoriasTableOrderingComposer,
          $$CategoriasTableAnnotationComposer,
          $$CategoriasTableCreateCompanionBuilder,
          $$CategoriasTableUpdateCompanionBuilder,
          (Categoria, BaseReferences<_$BaseDatos, $CategoriasTable, Categoria>),
          Categoria,
          PrefetchHooks Function()
        > {
  $$CategoriasTableTableManager(_$BaseDatos db, $CategoriasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> actualizado = const Value.absent(),
                Value<int?> borrado = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<String> icono = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriasCompanion(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                nombre: nombre,
                color: color,
                icono: icono,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int actualizado,
                Value<int?> borrado = const Value.absent(),
                required String nombre,
                required int color,
                required String icono,
                Value<int> rowid = const Value.absent(),
              }) => CategoriasCompanion.insert(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                nombre: nombre,
                color: color,
                icono: icono,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriasTable, Categoria>(table),
                  BaseReferences<_$BaseDatos, $CategoriasTable, Categoria>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategoriasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $CategoriasTable,
      Categoria,
      $$CategoriasTableFilterComposer,
      $$CategoriasTableOrderingComposer,
      $$CategoriasTableAnnotationComposer,
      $$CategoriasTableCreateCompanionBuilder,
      $$CategoriasTableUpdateCompanionBuilder,
      (Categoria, BaseReferences<_$BaseDatos, $CategoriasTable, Categoria>),
      Categoria,
      PrefetchHooks Function()
    >;
typedef $$EtiquetasTableCreateCompanionBuilder = EtiquetasCompanion Function({
  required String id,
  required int actualizado,
  Value<int?> borrado,
  required String nombre,
  Value<int> rowid,
});
typedef $$EtiquetasTableUpdateCompanionBuilder = EtiquetasCompanion Function({
  Value<String> id,
  Value<int> actualizado,
  Value<int?> borrado,
  Value<String> nombre,
  Value<int> rowid,
});

class $$EtiquetasTableFilterComposer
    extends Composer<_$BaseDatos, $EtiquetasTable> {
  $$EtiquetasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EtiquetasTableOrderingComposer
    extends Composer<_$BaseDatos, $EtiquetasTable> {
  $$EtiquetasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EtiquetasTableAnnotationComposer
    extends Composer<_$BaseDatos, $EtiquetasTable> {
  $$EtiquetasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => column,
  );

  GeneratedColumn<int> get borrado =>
      $composableBuilder(column: $table.borrado, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);
}

class $$EtiquetasTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $EtiquetasTable,
          Etiqueta,
          $$EtiquetasTableFilterComposer,
          $$EtiquetasTableOrderingComposer,
          $$EtiquetasTableAnnotationComposer,
          $$EtiquetasTableCreateCompanionBuilder,
          $$EtiquetasTableUpdateCompanionBuilder,
          (Etiqueta, BaseReferences<_$BaseDatos, $EtiquetasTable, Etiqueta>),
          Etiqueta,
          PrefetchHooks Function()
        > {
  $$EtiquetasTableTableManager(_$BaseDatos db, $EtiquetasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EtiquetasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EtiquetasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EtiquetasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> actualizado = const Value.absent(),
                Value<int?> borrado = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EtiquetasCompanion(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                nombre: nombre,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int actualizado,
                Value<int?> borrado = const Value.absent(),
                required String nombre,
                Value<int> rowid = const Value.absent(),
              }) => EtiquetasCompanion.insert(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                nombre: nombre,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EtiquetasTable, Etiqueta>(table),
                  BaseReferences<_$BaseDatos, $EtiquetasTable, Etiqueta>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EtiquetasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $EtiquetasTable,
      Etiqueta,
      $$EtiquetasTableFilterComposer,
      $$EtiquetasTableOrderingComposer,
      $$EtiquetasTableAnnotationComposer,
      $$EtiquetasTableCreateCompanionBuilder,
      $$EtiquetasTableUpdateCompanionBuilder,
      (Etiqueta, BaseReferences<_$BaseDatos, $EtiquetasTable, Etiqueta>),
      Etiqueta,
      PrefetchHooks Function()
    >;
typedef $$EtiquetasDeRecordatorioTableCreateCompanionBuilder =
    EtiquetasDeRecordatorioCompanion Function({
      required String id,
      required int actualizado,
      Value<int?> borrado,
      required String recordatorioId,
      required String etiquetaId,
      Value<int> rowid,
    });
typedef $$EtiquetasDeRecordatorioTableUpdateCompanionBuilder =
    EtiquetasDeRecordatorioCompanion Function({
      Value<String> id,
      Value<int> actualizado,
      Value<int?> borrado,
      Value<String> recordatorioId,
      Value<String> etiquetaId,
      Value<int> rowid,
    });

class $$EtiquetasDeRecordatorioTableFilterComposer
    extends Composer<_$BaseDatos, $EtiquetasDeRecordatorioTable> {
  $$EtiquetasDeRecordatorioTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etiquetaId => $composableBuilder(
    column: $table.etiquetaId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EtiquetasDeRecordatorioTableOrderingComposer
    extends Composer<_$BaseDatos, $EtiquetasDeRecordatorioTable> {
  $$EtiquetasDeRecordatorioTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etiquetaId => $composableBuilder(
    column: $table.etiquetaId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EtiquetasDeRecordatorioTableAnnotationComposer
    extends Composer<_$BaseDatos, $EtiquetasDeRecordatorioTable> {
  $$EtiquetasDeRecordatorioTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => column,
  );

  GeneratedColumn<int> get borrado =>
      $composableBuilder(column: $table.borrado, builder: (column) => column);

  GeneratedColumn<String> get recordatorioId => $composableBuilder(
    column: $table.recordatorioId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get etiquetaId => $composableBuilder(
    column: $table.etiquetaId,
    builder: (column) => column,
  );
}

class $$EtiquetasDeRecordatorioTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $EtiquetasDeRecordatorioTable,
          EtiquetasDeRecordatorioData,
          $$EtiquetasDeRecordatorioTableFilterComposer,
          $$EtiquetasDeRecordatorioTableOrderingComposer,
          $$EtiquetasDeRecordatorioTableAnnotationComposer,
          $$EtiquetasDeRecordatorioTableCreateCompanionBuilder,
          $$EtiquetasDeRecordatorioTableUpdateCompanionBuilder,
          (
            EtiquetasDeRecordatorioData,
            BaseReferences<
              _$BaseDatos,
              $EtiquetasDeRecordatorioTable,
              EtiquetasDeRecordatorioData
            >,
          ),
          EtiquetasDeRecordatorioData,
          PrefetchHooks Function()
        > {
  $$EtiquetasDeRecordatorioTableTableManager(
    _$BaseDatos db,
    $EtiquetasDeRecordatorioTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EtiquetasDeRecordatorioTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$EtiquetasDeRecordatorioTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EtiquetasDeRecordatorioTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> actualizado = const Value.absent(),
                Value<int?> borrado = const Value.absent(),
                Value<String> recordatorioId = const Value.absent(),
                Value<String> etiquetaId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EtiquetasDeRecordatorioCompanion(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                recordatorioId: recordatorioId,
                etiquetaId: etiquetaId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int actualizado,
                Value<int?> borrado = const Value.absent(),
                required String recordatorioId,
                required String etiquetaId,
                Value<int> rowid = const Value.absent(),
              }) => EtiquetasDeRecordatorioCompanion.insert(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                recordatorioId: recordatorioId,
                etiquetaId: etiquetaId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $EtiquetasDeRecordatorioTable,
                    EtiquetasDeRecordatorioData
                  >(table),
                  BaseReferences<
                    _$BaseDatos,
                    $EtiquetasDeRecordatorioTable,
                    EtiquetasDeRecordatorioData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EtiquetasDeRecordatorioTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $EtiquetasDeRecordatorioTable,
      EtiquetasDeRecordatorioData,
      $$EtiquetasDeRecordatorioTableFilterComposer,
      $$EtiquetasDeRecordatorioTableOrderingComposer,
      $$EtiquetasDeRecordatorioTableAnnotationComposer,
      $$EtiquetasDeRecordatorioTableCreateCompanionBuilder,
      $$EtiquetasDeRecordatorioTableUpdateCompanionBuilder,
      (
        EtiquetasDeRecordatorioData,
        BaseReferences<
          _$BaseDatos,
          $EtiquetasDeRecordatorioTable,
          EtiquetasDeRecordatorioData
        >,
      ),
      EtiquetasDeRecordatorioData,
      PrefetchHooks Function()
    >;
typedef $$ListasTableCreateCompanionBuilder = ListasCompanion Function({
  required String id,
  required int actualizado,
  Value<int?> borrado,
  required String nombre,
  Value<int> rowid,
});
typedef $$ListasTableUpdateCompanionBuilder = ListasCompanion Function({
  Value<String> id,
  Value<int> actualizado,
  Value<int?> borrado,
  Value<String> nombre,
  Value<int> rowid,
});

class $$ListasTableFilterComposer extends Composer<_$BaseDatos, $ListasTable> {
  $$ListasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ListasTableOrderingComposer
    extends Composer<_$BaseDatos, $ListasTable> {
  $$ListasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get borrado => $composableBuilder(
    column: $table.borrado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ListasTableAnnotationComposer
    extends Composer<_$BaseDatos, $ListasTable> {
  $$ListasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get actualizado => $composableBuilder(
    column: $table.actualizado,
    builder: (column) => column,
  );

  GeneratedColumn<int> get borrado =>
      $composableBuilder(column: $table.borrado, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);
}

class $$ListasTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $ListasTable,
          Lista,
          $$ListasTableFilterComposer,
          $$ListasTableOrderingComposer,
          $$ListasTableAnnotationComposer,
          $$ListasTableCreateCompanionBuilder,
          $$ListasTableUpdateCompanionBuilder,
          (Lista, BaseReferences<_$BaseDatos, $ListasTable, Lista>),
          Lista,
          PrefetchHooks Function()
        > {
  $$ListasTableTableManager(_$BaseDatos db, $ListasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> actualizado = const Value.absent(),
                Value<int?> borrado = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ListasCompanion(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                nombre: nombre,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int actualizado,
                Value<int?> borrado = const Value.absent(),
                required String nombre,
                Value<int> rowid = const Value.absent(),
              }) => ListasCompanion.insert(
                id: id,
                actualizado: actualizado,
                borrado: borrado,
                nombre: nombre,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ListasTable, Lista>(table),
                  BaseReferences<_$BaseDatos, $ListasTable, Lista>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ListasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $ListasTable,
      Lista,
      $$ListasTableFilterComposer,
      $$ListasTableOrderingComposer,
      $$ListasTableAnnotationComposer,
      $$ListasTableCreateCompanionBuilder,
      $$ListasTableUpdateCompanionBuilder,
      (Lista, BaseReferences<_$BaseDatos, $ListasTable, Lista>),
      Lista,
      PrefetchHooks Function()
    >;
typedef $$AjustesTableCreateCompanionBuilder = AjustesCompanion Function({
  required String clave,
  required String valor,
  Value<int> rowid,
});
typedef $$AjustesTableUpdateCompanionBuilder = AjustesCompanion Function({
  Value<String> clave,
  Value<String> valor,
  Value<int> rowid,
});

class $$AjustesTableFilterComposer
    extends Composer<_$BaseDatos, $AjustesTable> {
  $$AjustesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get clave => $composableBuilder(
    column: $table.clave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AjustesTableOrderingComposer
    extends Composer<_$BaseDatos, $AjustesTable> {
  $$AjustesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get clave => $composableBuilder(
    column: $table.clave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AjustesTableAnnotationComposer
    extends Composer<_$BaseDatos, $AjustesTable> {
  $$AjustesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get clave =>
      $composableBuilder(column: $table.clave, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$AjustesTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $AjustesTable,
          Ajuste,
          $$AjustesTableFilterComposer,
          $$AjustesTableOrderingComposer,
          $$AjustesTableAnnotationComposer,
          $$AjustesTableCreateCompanionBuilder,
          $$AjustesTableUpdateCompanionBuilder,
          (Ajuste, BaseReferences<_$BaseDatos, $AjustesTable, Ajuste>),
          Ajuste,
          PrefetchHooks Function()
        > {
  $$AjustesTableTableManager(_$BaseDatos db, $AjustesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AjustesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AjustesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AjustesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> clave = const Value.absent(),
            Value<String> valor = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AjustesCompanion(clave: clave, valor: valor, rowid: rowid),
          createCompanionCallback:
              ({
                required String clave,
                required String valor,
                Value<int> rowid = const Value.absent(),
              }) => AjustesCompanion.insert(
                clave: clave,
                valor: valor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AjustesTable, Ajuste>(table),
                  BaseReferences<_$BaseDatos, $AjustesTable, Ajuste>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AjustesTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $AjustesTable,
      Ajuste,
      $$AjustesTableFilterComposer,
      $$AjustesTableOrderingComposer,
      $$AjustesTableAnnotationComposer,
      $$AjustesTableCreateCompanionBuilder,
      $$AjustesTableUpdateCompanionBuilder,
      (Ajuste, BaseReferences<_$BaseDatos, $AjustesTable, Ajuste>),
      Ajuste,
      PrefetchHooks Function()
    >;

class $BaseDatosManager {
  final _$BaseDatos _db;
  $BaseDatosManager(this._db);
  $$RecordatoriosTableTableManager get recordatorios =>
      $$RecordatoriosTableTableManager(_db, _db.recordatorios);
  $$OcurrenciasTableTableManager get ocurrencias =>
      $$OcurrenciasTableTableManager(_db, _db.ocurrencias);
  $$SubtareasTableTableManager get subtareas =>
      $$SubtareasTableTableManager(_db, _db.subtareas);
  $$AdjuntosTableTableManager get adjuntos =>
      $$AdjuntosTableTableManager(_db, _db.adjuntos);
  $$CategoriasTableTableManager get categorias =>
      $$CategoriasTableTableManager(_db, _db.categorias);
  $$EtiquetasTableTableManager get etiquetas =>
      $$EtiquetasTableTableManager(_db, _db.etiquetas);
  $$EtiquetasDeRecordatorioTableTableManager get etiquetasDeRecordatorio =>
      $$EtiquetasDeRecordatorioTableTableManager(
        _db,
        _db.etiquetasDeRecordatorio,
      );
  $$ListasTableTableManager get listas =>
      $$ListasTableTableManager(_db, _db.listas);
  $$AjustesTableTableManager get ajustes =>
      $$AjustesTableTableManager(_db, _db.ajustes);
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $RoutinesTable extends Routines
    with TableInfo<$RoutinesTable, RoutineRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prepareMsMeta = const VerificationMeta(
    'prepareMs',
  );
  @override
  late final GeneratedColumn<int> prepareMs = GeneratedColumn<int>(
    'prepare_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _roundsMeta = const VerificationMeta('rounds');
  @override
  late final GeneratedColumn<int> rounds = GeneratedColumn<int>(
    'rounds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skipLastRestMeta = const VerificationMeta(
    'skipLastRest',
  );
  @override
  late final GeneratedColumn<bool> skipLastRest = GeneratedColumn<bool>(
    'skip_last_rest',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("skip_last_rest" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _cooldownMsMeta = const VerificationMeta(
    'cooldownMs',
  );
  @override
  late final GeneratedColumn<int> cooldownMs = GeneratedColumn<int>(
    'cooldown_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    prepareMs,
    rounds,
    skipLastRest,
    cooldownMs,
    updatedAt,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routines';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('prepare_ms')) {
      context.handle(
        _prepareMsMeta,
        prepareMs.isAcceptableOrUnknown(data['prepare_ms']!, _prepareMsMeta),
      );
    }
    if (data.containsKey('rounds')) {
      context.handle(
        _roundsMeta,
        rounds.isAcceptableOrUnknown(data['rounds']!, _roundsMeta),
      );
    } else if (isInserting) {
      context.missing(_roundsMeta);
    }
    if (data.containsKey('skip_last_rest')) {
      context.handle(
        _skipLastRestMeta,
        skipLastRest.isAcceptableOrUnknown(
          data['skip_last_rest']!,
          _skipLastRestMeta,
        ),
      );
    }
    if (data.containsKey('cooldown_ms')) {
      context.handle(
        _cooldownMsMeta,
        cooldownMs.isAcceptableOrUnknown(data['cooldown_ms']!, _cooldownMsMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoutineRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      prepareMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prepare_ms'],
      ),
      rounds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rounds'],
      )!,
      skipLastRest: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}skip_last_rest'],
      )!,
      cooldownMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cooldown_ms'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $RoutinesTable createAlias(String alias) {
    return $RoutinesTable(attachedDatabase, alias);
  }
}

class RoutineRow extends DataClass implements Insertable<RoutineRow> {
  final String id;
  final String name;
  final int? prepareMs;
  final int rounds;
  final bool skipLastRest;
  final int? cooldownMs;
  final DateTime updatedAt;
  final int sortOrder;
  const RoutineRow({
    required this.id,
    required this.name,
    this.prepareMs,
    required this.rounds,
    required this.skipLastRest,
    this.cooldownMs,
    required this.updatedAt,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || prepareMs != null) {
      map['prepare_ms'] = Variable<int>(prepareMs);
    }
    map['rounds'] = Variable<int>(rounds);
    map['skip_last_rest'] = Variable<bool>(skipLastRest);
    if (!nullToAbsent || cooldownMs != null) {
      map['cooldown_ms'] = Variable<int>(cooldownMs);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  RoutinesCompanion toCompanion(bool nullToAbsent) {
    return RoutinesCompanion(
      id: Value(id),
      name: Value(name),
      prepareMs: prepareMs == null && nullToAbsent
          ? const Value.absent()
          : Value(prepareMs),
      rounds: Value(rounds),
      skipLastRest: Value(skipLastRest),
      cooldownMs: cooldownMs == null && nullToAbsent
          ? const Value.absent()
          : Value(cooldownMs),
      updatedAt: Value(updatedAt),
      sortOrder: Value(sortOrder),
    );
  }

  factory RoutineRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      prepareMs: serializer.fromJson<int?>(json['prepareMs']),
      rounds: serializer.fromJson<int>(json['rounds']),
      skipLastRest: serializer.fromJson<bool>(json['skipLastRest']),
      cooldownMs: serializer.fromJson<int?>(json['cooldownMs']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'prepareMs': serializer.toJson<int?>(prepareMs),
      'rounds': serializer.toJson<int>(rounds),
      'skipLastRest': serializer.toJson<bool>(skipLastRest),
      'cooldownMs': serializer.toJson<int?>(cooldownMs),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  RoutineRow copyWith({
    String? id,
    String? name,
    Value<int?> prepareMs = const Value.absent(),
    int? rounds,
    bool? skipLastRest,
    Value<int?> cooldownMs = const Value.absent(),
    DateTime? updatedAt,
    int? sortOrder,
  }) => RoutineRow(
    id: id ?? this.id,
    name: name ?? this.name,
    prepareMs: prepareMs.present ? prepareMs.value : this.prepareMs,
    rounds: rounds ?? this.rounds,
    skipLastRest: skipLastRest ?? this.skipLastRest,
    cooldownMs: cooldownMs.present ? cooldownMs.value : this.cooldownMs,
    updatedAt: updatedAt ?? this.updatedAt,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  RoutineRow copyWithCompanion(RoutinesCompanion data) {
    return RoutineRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      prepareMs: data.prepareMs.present ? data.prepareMs.value : this.prepareMs,
      rounds: data.rounds.present ? data.rounds.value : this.rounds,
      skipLastRest: data.skipLastRest.present
          ? data.skipLastRest.value
          : this.skipLastRest,
      cooldownMs: data.cooldownMs.present
          ? data.cooldownMs.value
          : this.cooldownMs,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('prepareMs: $prepareMs, ')
          ..write('rounds: $rounds, ')
          ..write('skipLastRest: $skipLastRest, ')
          ..write('cooldownMs: $cooldownMs, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    prepareMs,
    rounds,
    skipLastRest,
    cooldownMs,
    updatedAt,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.prepareMs == this.prepareMs &&
          other.rounds == this.rounds &&
          other.skipLastRest == this.skipLastRest &&
          other.cooldownMs == this.cooldownMs &&
          other.updatedAt == this.updatedAt &&
          other.sortOrder == this.sortOrder);
}

class RoutinesCompanion extends UpdateCompanion<RoutineRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<int?> prepareMs;
  final Value<int> rounds;
  final Value<bool> skipLastRest;
  final Value<int?> cooldownMs;
  final Value<DateTime> updatedAt;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const RoutinesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.prepareMs = const Value.absent(),
    this.rounds = const Value.absent(),
    this.skipLastRest = const Value.absent(),
    this.cooldownMs = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoutinesCompanion.insert({
    required String id,
    required String name,
    this.prepareMs = const Value.absent(),
    required int rounds,
    this.skipLastRest = const Value.absent(),
    this.cooldownMs = const Value.absent(),
    required DateTime updatedAt,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       rounds = Value(rounds),
       updatedAt = Value(updatedAt);
  static Insertable<RoutineRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? prepareMs,
    Expression<int>? rounds,
    Expression<bool>? skipLastRest,
    Expression<int>? cooldownMs,
    Expression<DateTime>? updatedAt,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (prepareMs != null) 'prepare_ms': prepareMs,
      if (rounds != null) 'rounds': rounds,
      if (skipLastRest != null) 'skip_last_rest': skipLastRest,
      if (cooldownMs != null) 'cooldown_ms': cooldownMs,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoutinesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int?>? prepareMs,
    Value<int>? rounds,
    Value<bool>? skipLastRest,
    Value<int?>? cooldownMs,
    Value<DateTime>? updatedAt,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return RoutinesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      prepareMs: prepareMs ?? this.prepareMs,
      rounds: rounds ?? this.rounds,
      skipLastRest: skipLastRest ?? this.skipLastRest,
      cooldownMs: cooldownMs ?? this.cooldownMs,
      updatedAt: updatedAt ?? this.updatedAt,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (prepareMs.present) {
      map['prepare_ms'] = Variable<int>(prepareMs.value);
    }
    if (rounds.present) {
      map['rounds'] = Variable<int>(rounds.value);
    }
    if (skipLastRest.present) {
      map['skip_last_rest'] = Variable<bool>(skipLastRest.value);
    }
    if (cooldownMs.present) {
      map['cooldown_ms'] = Variable<int>(cooldownMs.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutinesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('prepareMs: $prepareMs, ')
          ..write('rounds: $rounds, ')
          ..write('skipLastRest: $skipLastRest, ')
          ..write('cooldownMs: $cooldownMs, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoutinePhasesTable extends RoutinePhases
    with TableInfo<$RoutinePhasesTable, PhaseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutinePhasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  @override
  late final GeneratedColumn<String> routineId = GeneratedColumn<String>(
    'routine_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routines (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PhaseKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PhaseKind>($RoutinePhasesTable.$converterkind);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    routineId,
    position,
    name,
    durationMs,
    colorValue,
    kind,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_phases';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhaseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_routineIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMsMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhaseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhaseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}routine_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      kind: $RoutinePhasesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
    );
  }

  @override
  $RoutinePhasesTable createAlias(String alias) {
    return $RoutinePhasesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PhaseKind, String, String> $converterkind =
      const EnumNameConverter<PhaseKind>(PhaseKind.values);
}

class PhaseRow extends DataClass implements Insertable<PhaseRow> {
  final String id;
  final String routineId;
  final int position;
  final String name;
  final int durationMs;
  final int colorValue;
  final PhaseKind kind;
  const PhaseRow({
    required this.id,
    required this.routineId,
    required this.position,
    required this.name,
    required this.durationMs,
    required this.colorValue,
    required this.kind,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['routine_id'] = Variable<String>(routineId);
    map['position'] = Variable<int>(position);
    map['name'] = Variable<String>(name);
    map['duration_ms'] = Variable<int>(durationMs);
    map['color_value'] = Variable<int>(colorValue);
    {
      map['kind'] = Variable<String>(
        $RoutinePhasesTable.$converterkind.toSql(kind),
      );
    }
    return map;
  }

  RoutinePhasesCompanion toCompanion(bool nullToAbsent) {
    return RoutinePhasesCompanion(
      id: Value(id),
      routineId: Value(routineId),
      position: Value(position),
      name: Value(name),
      durationMs: Value(durationMs),
      colorValue: Value(colorValue),
      kind: Value(kind),
    );
  }

  factory PhaseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhaseRow(
      id: serializer.fromJson<String>(json['id']),
      routineId: serializer.fromJson<String>(json['routineId']),
      position: serializer.fromJson<int>(json['position']),
      name: serializer.fromJson<String>(json['name']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      kind: $RoutinePhasesTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'routineId': serializer.toJson<String>(routineId),
      'position': serializer.toJson<int>(position),
      'name': serializer.toJson<String>(name),
      'durationMs': serializer.toJson<int>(durationMs),
      'colorValue': serializer.toJson<int>(colorValue),
      'kind': serializer.toJson<String>(
        $RoutinePhasesTable.$converterkind.toJson(kind),
      ),
    };
  }

  PhaseRow copyWith({
    String? id,
    String? routineId,
    int? position,
    String? name,
    int? durationMs,
    int? colorValue,
    PhaseKind? kind,
  }) => PhaseRow(
    id: id ?? this.id,
    routineId: routineId ?? this.routineId,
    position: position ?? this.position,
    name: name ?? this.name,
    durationMs: durationMs ?? this.durationMs,
    colorValue: colorValue ?? this.colorValue,
    kind: kind ?? this.kind,
  );
  PhaseRow copyWithCompanion(RoutinePhasesCompanion data) {
    return PhaseRow(
      id: data.id.present ? data.id.value : this.id,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      position: data.position.present ? data.position.value : this.position,
      name: data.name.present ? data.name.value : this.name,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      kind: data.kind.present ? data.kind.value : this.kind,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhaseRow(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('durationMs: $durationMs, ')
          ..write('colorValue: $colorValue, ')
          ..write('kind: $kind')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, routineId, position, name, durationMs, colorValue, kind);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhaseRow &&
          other.id == this.id &&
          other.routineId == this.routineId &&
          other.position == this.position &&
          other.name == this.name &&
          other.durationMs == this.durationMs &&
          other.colorValue == this.colorValue &&
          other.kind == this.kind);
}

class RoutinePhasesCompanion extends UpdateCompanion<PhaseRow> {
  final Value<String> id;
  final Value<String> routineId;
  final Value<int> position;
  final Value<String> name;
  final Value<int> durationMs;
  final Value<int> colorValue;
  final Value<PhaseKind> kind;
  final Value<int> rowid;
  const RoutinePhasesCompanion({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.position = const Value.absent(),
    this.name = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.kind = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoutinePhasesCompanion.insert({
    required String id,
    required String routineId,
    required int position,
    required String name,
    required int durationMs,
    required int colorValue,
    required PhaseKind kind,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       routineId = Value(routineId),
       position = Value(position),
       name = Value(name),
       durationMs = Value(durationMs),
       colorValue = Value(colorValue),
       kind = Value(kind);
  static Insertable<PhaseRow> custom({
    Expression<String>? id,
    Expression<String>? routineId,
    Expression<int>? position,
    Expression<String>? name,
    Expression<int>? durationMs,
    Expression<int>? colorValue,
    Expression<String>? kind,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      if (position != null) 'position': position,
      if (name != null) 'name': name,
      if (durationMs != null) 'duration_ms': durationMs,
      if (colorValue != null) 'color_value': colorValue,
      if (kind != null) 'kind': kind,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoutinePhasesCompanion copyWith({
    Value<String>? id,
    Value<String>? routineId,
    Value<int>? position,
    Value<String>? name,
    Value<int>? durationMs,
    Value<int>? colorValue,
    Value<PhaseKind>? kind,
    Value<int>? rowid,
  }) {
    return RoutinePhasesCompanion(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      position: position ?? this.position,
      name: name ?? this.name,
      durationMs: durationMs ?? this.durationMs,
      colorValue: colorValue ?? this.colorValue,
      kind: kind ?? this.kind,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<String>(routineId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $RoutinePhasesTable.$converterkind.toSql(kind.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutinePhasesCompanion(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('durationMs: $durationMs, ')
          ..write('colorValue: $colorValue, ')
          ..write('kind: $kind, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RoutinesTable routines = $RoutinesTable(this);
  late final $RoutinePhasesTable routinePhases = $RoutinePhasesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [routines, routinePhases];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('routine_phases', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$RoutinesTableCreateCompanionBuilder =
    RoutinesCompanion Function({
      required String id,
      required String name,
      Value<int?> prepareMs,
      required int rounds,
      Value<bool> skipLastRest,
      Value<int?> cooldownMs,
      required DateTime updatedAt,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$RoutinesTableUpdateCompanionBuilder =
    RoutinesCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int?> prepareMs,
      Value<int> rounds,
      Value<bool> skipLastRest,
      Value<int?> cooldownMs,
      Value<DateTime> updatedAt,
      Value<int> sortOrder,
      Value<int> rowid,
    });

final class $$RoutinesTableReferences
    extends BaseReferences<_$AppDatabase, $RoutinesTable, RoutineRow> {
  $$RoutinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RoutinePhasesTable, List<PhaseRow>>
  _routinePhasesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.routinePhases,
    aliasName: $_aliasNameGenerator(db.routines.id, db.routinePhases.routineId),
  );

  $$RoutinePhasesTableProcessedTableManager get routinePhasesRefs {
    final manager = $$RoutinePhasesTableTableManager(
      $_db,
      $_db.routinePhases,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_routinePhasesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoutinesTableFilterComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get prepareMs => $composableBuilder(
    column: $table.prepareMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rounds => $composableBuilder(
    column: $table.rounds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get skipLastRest => $composableBuilder(
    column: $table.skipLastRest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cooldownMs => $composableBuilder(
    column: $table.cooldownMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> routinePhasesRefs(
    Expression<bool> Function($$RoutinePhasesTableFilterComposer f) f,
  ) {
    final $$RoutinePhasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routinePhases,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinePhasesTableFilterComposer(
            $db: $db,
            $table: $db.routinePhases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutinesTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get prepareMs => $composableBuilder(
    column: $table.prepareMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rounds => $composableBuilder(
    column: $table.rounds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get skipLastRest => $composableBuilder(
    column: $table.skipLastRest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cooldownMs => $composableBuilder(
    column: $table.cooldownMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoutinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get prepareMs =>
      $composableBuilder(column: $table.prepareMs, builder: (column) => column);

  GeneratedColumn<int> get rounds =>
      $composableBuilder(column: $table.rounds, builder: (column) => column);

  GeneratedColumn<bool> get skipLastRest => $composableBuilder(
    column: $table.skipLastRest,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cooldownMs => $composableBuilder(
    column: $table.cooldownMs,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> routinePhasesRefs<T extends Object>(
    Expression<T> Function($$RoutinePhasesTableAnnotationComposer a) f,
  ) {
    final $$RoutinePhasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routinePhases,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinePhasesTableAnnotationComposer(
            $db: $db,
            $table: $db.routinePhases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutinesTable,
          RoutineRow,
          $$RoutinesTableFilterComposer,
          $$RoutinesTableOrderingComposer,
          $$RoutinesTableAnnotationComposer,
          $$RoutinesTableCreateCompanionBuilder,
          $$RoutinesTableUpdateCompanionBuilder,
          (RoutineRow, $$RoutinesTableReferences),
          RoutineRow,
          PrefetchHooks Function({bool routinePhasesRefs})
        > {
  $$RoutinesTableTableManager(_$AppDatabase db, $RoutinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> prepareMs = const Value.absent(),
                Value<int> rounds = const Value.absent(),
                Value<bool> skipLastRest = const Value.absent(),
                Value<int?> cooldownMs = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutinesCompanion(
                id: id,
                name: name,
                prepareMs: prepareMs,
                rounds: rounds,
                skipLastRest: skipLastRest,
                cooldownMs: cooldownMs,
                updatedAt: updatedAt,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<int?> prepareMs = const Value.absent(),
                required int rounds,
                Value<bool> skipLastRest = const Value.absent(),
                Value<int?> cooldownMs = const Value.absent(),
                required DateTime updatedAt,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutinesCompanion.insert(
                id: id,
                name: name,
                prepareMs: prepareMs,
                rounds: rounds,
                skipLastRest: skipLastRest,
                cooldownMs: cooldownMs,
                updatedAt: updatedAt,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RoutinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routinePhasesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (routinePhasesRefs) db.routinePhases,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (routinePhasesRefs)
                    await $_getPrefetchedData<
                      RoutineRow,
                      $RoutinesTable,
                      PhaseRow
                    >(
                      currentTable: table,
                      referencedTable: $$RoutinesTableReferences
                          ._routinePhasesRefsTable(db),
                      managerFromTypedResult: (p0) => $$RoutinesTableReferences(
                        db,
                        table,
                        p0,
                      ).routinePhasesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.routineId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RoutinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutinesTable,
      RoutineRow,
      $$RoutinesTableFilterComposer,
      $$RoutinesTableOrderingComposer,
      $$RoutinesTableAnnotationComposer,
      $$RoutinesTableCreateCompanionBuilder,
      $$RoutinesTableUpdateCompanionBuilder,
      (RoutineRow, $$RoutinesTableReferences),
      RoutineRow,
      PrefetchHooks Function({bool routinePhasesRefs})
    >;
typedef $$RoutinePhasesTableCreateCompanionBuilder =
    RoutinePhasesCompanion Function({
      required String id,
      required String routineId,
      required int position,
      required String name,
      required int durationMs,
      required int colorValue,
      required PhaseKind kind,
      Value<int> rowid,
    });
typedef $$RoutinePhasesTableUpdateCompanionBuilder =
    RoutinePhasesCompanion Function({
      Value<String> id,
      Value<String> routineId,
      Value<int> position,
      Value<String> name,
      Value<int> durationMs,
      Value<int> colorValue,
      Value<PhaseKind> kind,
      Value<int> rowid,
    });

final class $$RoutinePhasesTableReferences
    extends BaseReferences<_$AppDatabase, $RoutinePhasesTable, PhaseRow> {
  $$RoutinePhasesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RoutinesTable _routineIdTable(_$AppDatabase db) =>
      db.routines.createAlias(
        $_aliasNameGenerator(db.routinePhases.routineId, db.routines.id),
      );

  $$RoutinesTableProcessedTableManager get routineId {
    final $_column = $_itemColumn<String>('routine_id')!;

    final manager = $$RoutinesTableTableManager(
      $_db,
      $_db.routines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RoutinePhasesTableFilterComposer
    extends Composer<_$AppDatabase, $RoutinePhasesTable> {
  $$RoutinePhasesTableFilterComposer({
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

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PhaseKind, PhaseKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$RoutinesTableFilterComposer get routineId {
    final $$RoutinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableFilterComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutinePhasesTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutinePhasesTable> {
  $$RoutinePhasesTableOrderingComposer({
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

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoutinesTableOrderingComposer get routineId {
    final $$RoutinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableOrderingComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutinePhasesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutinePhasesTable> {
  $$RoutinePhasesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
    column: $table.durationMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<PhaseKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  $$RoutinesTableAnnotationComposer get routineId {
    final $$RoutinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableAnnotationComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutinePhasesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutinePhasesTable,
          PhaseRow,
          $$RoutinePhasesTableFilterComposer,
          $$RoutinePhasesTableOrderingComposer,
          $$RoutinePhasesTableAnnotationComposer,
          $$RoutinePhasesTableCreateCompanionBuilder,
          $$RoutinePhasesTableUpdateCompanionBuilder,
          (PhaseRow, $$RoutinePhasesTableReferences),
          PhaseRow,
          PrefetchHooks Function({bool routineId})
        > {
  $$RoutinePhasesTableTableManager(_$AppDatabase db, $RoutinePhasesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutinePhasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutinePhasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutinePhasesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> routineId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> durationMs = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<PhaseKind> kind = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutinePhasesCompanion(
                id: id,
                routineId: routineId,
                position: position,
                name: name,
                durationMs: durationMs,
                colorValue: colorValue,
                kind: kind,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String routineId,
                required int position,
                required String name,
                required int durationMs,
                required int colorValue,
                required PhaseKind kind,
                Value<int> rowid = const Value.absent(),
              }) => RoutinePhasesCompanion.insert(
                id: id,
                routineId: routineId,
                position: position,
                name: name,
                durationMs: durationMs,
                colorValue: colorValue,
                kind: kind,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RoutinePhasesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routineId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (routineId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.routineId,
                                referencedTable: $$RoutinePhasesTableReferences
                                    ._routineIdTable(db),
                                referencedColumn: $$RoutinePhasesTableReferences
                                    ._routineIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RoutinePhasesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutinePhasesTable,
      PhaseRow,
      $$RoutinePhasesTableFilterComposer,
      $$RoutinePhasesTableOrderingComposer,
      $$RoutinePhasesTableAnnotationComposer,
      $$RoutinePhasesTableCreateCompanionBuilder,
      $$RoutinePhasesTableUpdateCompanionBuilder,
      (PhaseRow, $$RoutinePhasesTableReferences),
      PhaseRow,
      PrefetchHooks Function({bool routineId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RoutinesTableTableManager get routines =>
      $$RoutinesTableTableManager(_db, _db.routines);
  $$RoutinePhasesTableTableManager get routinePhases =>
      $$RoutinePhasesTableTableManager(_db, _db.routinePhases);
}

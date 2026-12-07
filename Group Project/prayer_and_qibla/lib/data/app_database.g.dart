// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ReminderRowsTable extends ReminderRows
    with TableInfo<$ReminderRowsTable, ReminderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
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
  static const VerificationMeta _minutesBeforeMeta = const VerificationMeta(
    'minutesBefore',
  );
  @override
  late final GeneratedColumn<int> minutesBefore = GeneratedColumn<int>(
    'minutes_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _soundMeta = const VerificationMeta('sound');
  @override
  late final GeneratedColumn<String> sound = GeneratedColumn<String>(
    'sound',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Adhan (short)'),
  );
  static const VerificationMeta _vibrateMeta = const VerificationMeta(
    'vibrate',
  );
  @override
  late final GeneratedColumn<bool> vibrate = GeneratedColumn<bool>(
    'vibrate',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("vibrate" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _repeatDailyMeta = const VerificationMeta(
    'repeatDaily',
  );
  @override
  late final GeneratedColumn<bool> repeatDaily = GeneratedColumn<bool>(
    'repeat_daily',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("repeat_daily" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _customMeta = const VerificationMeta('custom');
  @override
  late final GeneratedColumn<bool> custom = GeneratedColumn<bool>(
    'custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("custom" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    minutesBefore,
    enabled,
    sound,
    vibrate,
    repeatDaily,
    custom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('minutes_before')) {
      context.handle(
        _minutesBeforeMeta,
        minutesBefore.isAcceptableOrUnknown(
          data['minutes_before']!,
          _minutesBeforeMeta,
        ),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('sound')) {
      context.handle(
        _soundMeta,
        sound.isAcceptableOrUnknown(data['sound']!, _soundMeta),
      );
    }
    if (data.containsKey('vibrate')) {
      context.handle(
        _vibrateMeta,
        vibrate.isAcceptableOrUnknown(data['vibrate']!, _vibrateMeta),
      );
    }
    if (data.containsKey('repeat_daily')) {
      context.handle(
        _repeatDailyMeta,
        repeatDaily.isAcceptableOrUnknown(
          data['repeat_daily']!,
          _repeatDailyMeta,
        ),
      );
    }
    if (data.containsKey('custom')) {
      context.handle(
        _customMeta,
        custom.isAcceptableOrUnknown(data['custom']!, _customMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      minutesBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes_before'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      sound: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sound'],
      )!,
      vibrate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}vibrate'],
      )!,
      repeatDaily: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}repeat_daily'],
      )!,
      custom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}custom'],
      )!,
    );
  }

  @override
  $ReminderRowsTable createAlias(String alias) {
    return $ReminderRowsTable(attachedDatabase, alias);
  }
}

class ReminderRow extends DataClass implements Insertable<ReminderRow> {
  final int id;
  final String name;
  final int minutesBefore;
  final bool enabled;
  final String sound;
  final bool vibrate;
  final bool repeatDaily;
  final bool custom;
  const ReminderRow({
    required this.id,
    required this.name,
    required this.minutesBefore,
    required this.enabled,
    required this.sound,
    required this.vibrate,
    required this.repeatDaily,
    required this.custom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['minutes_before'] = Variable<int>(minutesBefore);
    map['enabled'] = Variable<bool>(enabled);
    map['sound'] = Variable<String>(sound);
    map['vibrate'] = Variable<bool>(vibrate);
    map['repeat_daily'] = Variable<bool>(repeatDaily);
    map['custom'] = Variable<bool>(custom);
    return map;
  }

  ReminderRowsCompanion toCompanion(bool nullToAbsent) {
    return ReminderRowsCompanion(
      id: Value(id),
      name: Value(name),
      minutesBefore: Value(minutesBefore),
      enabled: Value(enabled),
      sound: Value(sound),
      vibrate: Value(vibrate),
      repeatDaily: Value(repeatDaily),
      custom: Value(custom),
    );
  }

  factory ReminderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      minutesBefore: serializer.fromJson<int>(json['minutesBefore']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      sound: serializer.fromJson<String>(json['sound']),
      vibrate: serializer.fromJson<bool>(json['vibrate']),
      repeatDaily: serializer.fromJson<bool>(json['repeatDaily']),
      custom: serializer.fromJson<bool>(json['custom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'minutesBefore': serializer.toJson<int>(minutesBefore),
      'enabled': serializer.toJson<bool>(enabled),
      'sound': serializer.toJson<String>(sound),
      'vibrate': serializer.toJson<bool>(vibrate),
      'repeatDaily': serializer.toJson<bool>(repeatDaily),
      'custom': serializer.toJson<bool>(custom),
    };
  }

  ReminderRow copyWith({
    int? id,
    String? name,
    int? minutesBefore,
    bool? enabled,
    String? sound,
    bool? vibrate,
    bool? repeatDaily,
    bool? custom,
  }) => ReminderRow(
    id: id ?? this.id,
    name: name ?? this.name,
    minutesBefore: minutesBefore ?? this.minutesBefore,
    enabled: enabled ?? this.enabled,
    sound: sound ?? this.sound,
    vibrate: vibrate ?? this.vibrate,
    repeatDaily: repeatDaily ?? this.repeatDaily,
    custom: custom ?? this.custom,
  );
  ReminderRow copyWithCompanion(ReminderRowsCompanion data) {
    return ReminderRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      minutesBefore: data.minutesBefore.present
          ? data.minutesBefore.value
          : this.minutesBefore,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      sound: data.sound.present ? data.sound.value : this.sound,
      vibrate: data.vibrate.present ? data.vibrate.value : this.vibrate,
      repeatDaily: data.repeatDaily.present
          ? data.repeatDaily.value
          : this.repeatDaily,
      custom: data.custom.present ? data.custom.value : this.custom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('minutesBefore: $minutesBefore, ')
          ..write('enabled: $enabled, ')
          ..write('sound: $sound, ')
          ..write('vibrate: $vibrate, ')
          ..write('repeatDaily: $repeatDaily, ')
          ..write('custom: $custom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    minutesBefore,
    enabled,
    sound,
    vibrate,
    repeatDaily,
    custom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.minutesBefore == this.minutesBefore &&
          other.enabled == this.enabled &&
          other.sound == this.sound &&
          other.vibrate == this.vibrate &&
          other.repeatDaily == this.repeatDaily &&
          other.custom == this.custom);
}

class ReminderRowsCompanion extends UpdateCompanion<ReminderRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> minutesBefore;
  final Value<bool> enabled;
  final Value<String> sound;
  final Value<bool> vibrate;
  final Value<bool> repeatDaily;
  final Value<bool> custom;
  const ReminderRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.minutesBefore = const Value.absent(),
    this.enabled = const Value.absent(),
    this.sound = const Value.absent(),
    this.vibrate = const Value.absent(),
    this.repeatDaily = const Value.absent(),
    this.custom = const Value.absent(),
  });
  ReminderRowsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.minutesBefore = const Value.absent(),
    this.enabled = const Value.absent(),
    this.sound = const Value.absent(),
    this.vibrate = const Value.absent(),
    this.repeatDaily = const Value.absent(),
    this.custom = const Value.absent(),
  }) : name = Value(name);
  static Insertable<ReminderRow> createCustom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? minutesBefore,
    Expression<bool>? enabled,
    Expression<String>? sound,
    Expression<bool>? vibrate,
    Expression<bool>? repeatDaily,
    Expression<bool>? custom,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (minutesBefore != null) 'minutes_before': minutesBefore,
      if (enabled != null) 'enabled': enabled,
      if (sound != null) 'sound': sound,
      if (vibrate != null) 'vibrate': vibrate,
      if (repeatDaily != null) 'repeat_daily': repeatDaily,
      if (custom != null) 'custom': custom,
    });
  }

  ReminderRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? minutesBefore,
    Value<bool>? enabled,
    Value<String>? sound,
    Value<bool>? vibrate,
    Value<bool>? repeatDaily,
    Value<bool>? custom,
  }) {
    return ReminderRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      minutesBefore: minutesBefore ?? this.minutesBefore,
      enabled: enabled ?? this.enabled,
      sound: sound ?? this.sound,
      vibrate: vibrate ?? this.vibrate,
      repeatDaily: repeatDaily ?? this.repeatDaily,
      custom: custom ?? this.custom,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (minutesBefore.present) {
      map['minutes_before'] = Variable<int>(minutesBefore.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (sound.present) {
      map['sound'] = Variable<String>(sound.value);
    }
    if (vibrate.present) {
      map['vibrate'] = Variable<bool>(vibrate.value);
    }
    if (repeatDaily.present) {
      map['repeat_daily'] = Variable<bool>(repeatDaily.value);
    }
    if (custom.present) {
      map['custom'] = Variable<bool>(custom.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('minutesBefore: $minutesBefore, ')
          ..write('enabled: $enabled, ')
          ..write('sound: $sound, ')
          ..write('vibrate: $vibrate, ')
          ..write('repeatDaily: $repeatDaily, ')
          ..write('custom: $custom')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ReminderRowsTable reminderRows = $ReminderRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [reminderRows];
}

typedef $$ReminderRowsTableCreateCompanionBuilder =
    ReminderRowsCompanion Function({
      Value<int> id,
      required String name,
      Value<int> minutesBefore,
      Value<bool> enabled,
      Value<String> sound,
      Value<bool> vibrate,
      Value<bool> repeatDaily,
      Value<bool> custom,
    });
typedef $$ReminderRowsTableUpdateCompanionBuilder =
    ReminderRowsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> minutesBefore,
      Value<bool> enabled,
      Value<String> sound,
      Value<bool> vibrate,
      Value<bool> repeatDaily,
      Value<bool> custom,
    });

class $$ReminderRowsTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderRowsTable> {
  $$ReminderRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutesBefore => $composableBuilder(
    column: $table.minutesBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get vibrate => $composableBuilder(
    column: $table.vibrate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get repeatDaily => $composableBuilder(
    column: $table.repeatDaily,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReminderRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderRowsTable> {
  $$ReminderRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutesBefore => $composableBuilder(
    column: $table.minutesBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sound => $composableBuilder(
    column: $table.sound,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get vibrate => $composableBuilder(
    column: $table.vibrate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get repeatDaily => $composableBuilder(
    column: $table.repeatDaily,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReminderRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderRowsTable> {
  $$ReminderRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get minutesBefore => $composableBuilder(
    column: $table.minutesBefore,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<String> get sound =>
      $composableBuilder(column: $table.sound, builder: (column) => column);

  GeneratedColumn<bool> get vibrate =>
      $composableBuilder(column: $table.vibrate, builder: (column) => column);

  GeneratedColumn<bool> get repeatDaily => $composableBuilder(
    column: $table.repeatDaily,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get custom =>
      $composableBuilder(column: $table.custom, builder: (column) => column);
}

class $$ReminderRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderRowsTable,
          ReminderRow,
          $$ReminderRowsTableFilterComposer,
          $$ReminderRowsTableOrderingComposer,
          $$ReminderRowsTableAnnotationComposer,
          $$ReminderRowsTableCreateCompanionBuilder,
          $$ReminderRowsTableUpdateCompanionBuilder,
          (
            ReminderRow,
            BaseReferences<_$AppDatabase, $ReminderRowsTable, ReminderRow>,
          ),
          ReminderRow,
          PrefetchHooks Function()
        > {
  $$ReminderRowsTableTableManager(_$AppDatabase db, $ReminderRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> minutesBefore = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<String> sound = const Value.absent(),
                Value<bool> vibrate = const Value.absent(),
                Value<bool> repeatDaily = const Value.absent(),
                Value<bool> custom = const Value.absent(),
              }) => ReminderRowsCompanion(
                id: id,
                name: name,
                minutesBefore: minutesBefore,
                enabled: enabled,
                sound: sound,
                vibrate: vibrate,
                repeatDaily: repeatDaily,
                custom: custom,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int> minutesBefore = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<String> sound = const Value.absent(),
                Value<bool> vibrate = const Value.absent(),
                Value<bool> repeatDaily = const Value.absent(),
                Value<bool> custom = const Value.absent(),
              }) => ReminderRowsCompanion.insert(
                id: id,
                name: name,
                minutesBefore: minutesBefore,
                enabled: enabled,
                sound: sound,
                vibrate: vibrate,
                repeatDaily: repeatDaily,
                custom: custom,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderRowsTable, ReminderRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReminderRowsTable,
                    ReminderRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderRowsTable,
      ReminderRow,
      $$ReminderRowsTableFilterComposer,
      $$ReminderRowsTableOrderingComposer,
      $$ReminderRowsTableAnnotationComposer,
      $$ReminderRowsTableCreateCompanionBuilder,
      $$ReminderRowsTableUpdateCompanionBuilder,
      (
        ReminderRow,
        BaseReferences<_$AppDatabase, $ReminderRowsTable, ReminderRow>,
      ),
      ReminderRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ReminderRowsTableTableManager get reminderRows =>
      $$ReminderRowsTableTableManager(_db, _db.reminderRows);
}

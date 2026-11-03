import 'package:drift/drift.dart';

import '../domain/routine.dart';

@DataClassName('RoutineRow')
class Routines extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get prepareMs => integer().nullable()();
  IntColumn get rounds => integer()();
  BoolColumn get skipLastRest => boolean().withDefault(const Constant(true))();
  IntColumn get cooldownMs => integer().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PhaseRow')
class RoutinePhases extends Table {
  TextColumn get id => text()();
  TextColumn get routineId =>
      text().references(Routines, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  TextColumn get name => text()();
  IntColumn get durationMs => integer()();
  IntColumn get colorValue => integer()();
  TextColumn get kind => textEnum<PhaseKind>()();

  @override
  Set<Column> get primaryKey => {id};
}

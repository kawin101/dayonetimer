import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../features/routines/application/routines_providers.dart'
    show legacyPhaseColors, phaseColors;
import '../../features/routines/data/tables.dart';
import '../../features/routines/domain/routine.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Routines, RoutinePhases])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'dayonetimer'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // v2: gym theme palette replaces the original muted colors.
        for (final (i, old) in legacyPhaseColors.indexed) {
          await customUpdate(
            'UPDATE routine_phases SET color_value = ? WHERE color_value = ?',
            variables: [
              Variable.withInt(phaseColors[i]),
              Variable.withInt(old),
            ],
            updates: {routinePhases},
          );
        }
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

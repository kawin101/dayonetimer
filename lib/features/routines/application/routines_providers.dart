import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../data/drift_routine_repository.dart';
import '../domain/routine.dart';
import '../domain/routine_repository.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final routineRepositoryProvider = Provider<RoutineRepository>(
  (ref) => DriftRoutineRepository(ref.watch(appDatabaseProvider)),
);

final routinesProvider = StreamProvider<List<Routine>>(
  (ref) => ref.watch(routineRepositoryProvider).watchAll(),
);

final routineProvider = FutureProvider.family<Routine?, String>(
  (ref, id) => ref.watch(routineRepositoryProvider).get(id),
);

const _uuid = Uuid();

String newId() => _uuid.v4();

/// Phase colors offered in the editor: neon on black. Index 0 is the work
/// default, index 1 the rest default.
const phaseColors = <int>[
  0xFF00E676, // green (work)
  0xFFFF1744, // red (rest)
  0xFFFFD600, // yellow
  0xFFFF6D00, // orange
  0xFF00B0FF, // blue
  0xFFD500F9, // purple
  0xFFFF4081, // pink
  0xFFECEFF1, // white
];

/// Colors used before the gym theme, same order as [phaseColors]; the
/// database migration maps each one to its replacement.
const legacyPhaseColors = <int>[
  0xFF2E7D32,
  0xFFC62828,
  0xFF1565C0,
  0xFFEF6C00,
  0xFF6A1B9A,
  0xFF00838F,
  0xFFAD1457,
  0xFF37474F,
];

int defaultColorFor(PhaseKind kind) =>
    kind == PhaseKind.work ? phaseColors[0] : phaseColors[1];

/// The example routine from the spec, seeded on first launch.
Routine defaultRoutine({
  required String name,
  required String stretch,
  required String rest,
}) => Routine(
  id: newId(),
  name: name,
  prepare: const Duration(seconds: 10),
  rounds: 26,
  skipLastRest: true,
  updatedAt: DateTime.now(),
  phases: [
    PhaseTemplate(
      id: newId(),
      name: stretch,
      duration: const Duration(seconds: 20),
      colorValue: phaseColors[0],
    ),
    PhaseTemplate(
      id: newId(),
      name: rest,
      duration: const Duration(seconds: 10),
      colorValue: phaseColors[1],
      kind: PhaseKind.rest,
    ),
  ],
);

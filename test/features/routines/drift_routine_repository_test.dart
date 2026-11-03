import 'package:dayonetimer/core/db/app_database.dart';
import 'package:dayonetimer/features/routines/application/routines_providers.dart';
import 'package:dayonetimer/features/routines/data/drift_routine_repository.dart';
import 'package:dayonetimer/features/routines/domain/routine.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late DriftRoutineRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftRoutineRepository(db);
  });

  tearDown(() => db.close());

  Routine sample() =>
      defaultRoutine(name: 'Daily', stretch: 'Stretch', rest: 'Rest');

  test('save and load keep phase order and fields', () async {
    final r = sample().copyWith(cooldown: const Duration(seconds: 45));
    await repo.save(r);
    final loaded = (await repo.get(r.id))!;
    expect(loaded.name, 'Daily');
    expect(loaded.phases.map((p) => p.name), ['Stretch', 'Rest']);
    expect(loaded.phases.last.kind, PhaseKind.rest);
    expect(loaded.prepare, const Duration(seconds: 10));
    expect(loaded.cooldown, const Duration(seconds: 45));
    expect(loaded.rounds, 26);
  });

  test('saving again replaces phases', () async {
    final r = sample();
    await repo.save(r);
    await repo.save(r.copyWith(phases: [r.phases.last, r.phases.first]));
    final loaded = (await repo.get(r.id))!;
    expect(loaded.phases.map((p) => p.name), ['Rest', 'Stretch']);
  });

  test('duplicate creates independent copy', () async {
    final r = sample();
    await repo.save(r);
    final copy = await repo.duplicate(r.id, name: 'Daily (copy)');
    expect(copy.id, isNot(r.id));
    expect(copy.phases.first.id, isNot(r.phases.first.id));
    expect((await repo.watchAll().first), hasLength(2));
  });

  test('delete cascades to phases', () async {
    final r = sample();
    await repo.save(r);
    await repo.delete(r.id);
    expect(await repo.get(r.id), isNull);
    expect(await repo.isEmpty(), isTrue);
    expect(await db.select(db.routinePhases).get(), isEmpty);
  });
}

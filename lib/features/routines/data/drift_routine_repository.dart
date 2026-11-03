import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../domain/routine.dart';
import '../domain/routine_repository.dart';

class DriftRoutineRepository implements RoutineRepository {
  DriftRoutineRepository(this._db, {DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _now;
  static const _uuid = Uuid();

  JoinedSelectStatement<HasResultSet, dynamic> _query() =>
      _db.select(_db.routines).join([
        leftOuterJoin(
          _db.routinePhases,
          _db.routinePhases.routineId.equalsExp(_db.routines.id),
        ),
      ])..orderBy([
        OrderingTerm.asc(_db.routines.sortOrder),
        OrderingTerm.desc(_db.routines.updatedAt),
        OrderingTerm.asc(_db.routinePhases.position),
      ]);

  List<Routine> _map(List<TypedResult> rows) {
    final byId = <String, RoutineRow>{};
    final phases = <String, List<PhaseTemplate>>{};
    for (final row in rows) {
      final r = row.readTable(_db.routines);
      byId.putIfAbsent(r.id, () => r);
      final p = row.readTableOrNull(_db.routinePhases);
      final list = phases.putIfAbsent(r.id, () => []);
      if (p != null) {
        list.add(
          PhaseTemplate(
            id: p.id,
            name: p.name,
            duration: Duration(milliseconds: p.durationMs),
            colorValue: p.colorValue,
            kind: p.kind,
          ),
        );
      }
    }
    return [
      for (final r in byId.values)
        Routine(
          id: r.id,
          name: r.name,
          prepare: r.prepareMs == null
              ? null
              : Duration(milliseconds: r.prepareMs!),
          phases: phases[r.id]!,
          rounds: r.rounds,
          skipLastRest: r.skipLastRest,
          cooldown: r.cooldownMs == null
              ? null
              : Duration(milliseconds: r.cooldownMs!),
          updatedAt: r.updatedAt,
          sortOrder: r.sortOrder,
        ),
    ];
  }

  @override
  Stream<List<Routine>> watchAll() => _query().watch().map(_map);

  @override
  Future<Routine?> get(String id) async {
    final rows = await (_query()..where(_db.routines.id.equals(id))).get();
    final list = _map(rows);
    return list.isEmpty ? null : list.first;
  }

  @override
  Future<void> save(Routine routine) => _db.transaction(() async {
    await _db
        .into(_db.routines)
        .insertOnConflictUpdate(
          RoutinesCompanion.insert(
            id: routine.id,
            name: routine.name.trim(),
            prepareMs: Value(routine.prepare?.inMilliseconds),
            rounds: routine.rounds,
            skipLastRest: Value(routine.skipLastRest),
            cooldownMs: Value(routine.cooldown?.inMilliseconds),
            updatedAt: _now(),
            sortOrder: Value(routine.sortOrder),
          ),
        );
    await (_db.delete(
      _db.routinePhases,
    )..where((p) => p.routineId.equals(routine.id))).go();
    await _db.batch((b) {
      b.insertAll(_db.routinePhases, [
        for (final (i, p) in routine.phases.indexed)
          RoutinePhasesCompanion.insert(
            id: p.id,
            routineId: routine.id,
            position: i,
            name: p.name.trim(),
            durationMs: p.duration.inMilliseconds,
            colorValue: p.colorValue,
            kind: p.kind,
          ),
      ]);
    });
  });

  @override
  Future<void> delete(String id) =>
      (_db.delete(_db.routines)..where((r) => r.id.equals(id))).go();

  @override
  Future<Routine> duplicate(String id, {required String name}) async {
    final original = await get(id);
    if (original == null) throw StateError('Routine $id not found');
    final copy = original.copyWith(
      id: _uuid.v4(),
      name: name,
      phases: [for (final p in original.phases) p.copyWith(id: _uuid.v4())],
    );
    await save(copy);
    return (await get(copy.id))!;
  }

  @override
  Future<bool> isEmpty() async {
    final count = _db.routines.id.count();
    final row = await (_db.selectOnly(
      _db.routines,
    )..addColumns([count])).getSingle();
    return (row.read(count) ?? 0) == 0;
  }
}

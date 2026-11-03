import 'routine.dart';

abstract interface class RoutineRepository {
  /// All routines ordered by `sortOrder`, then most recently updated.
  Stream<List<Routine>> watchAll();

  Future<Routine?> get(String id);

  /// Insert or replace a routine and its phases atomically.
  Future<void> save(Routine routine);

  Future<void> delete(String id);

  /// Copies a routine with fresh ids; returns the copy.
  Future<Routine> duplicate(String id, {required String name});

  Future<bool> isEmpty();
}

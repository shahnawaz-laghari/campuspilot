import 'package:drift/drift.dart';

import '../../domain/models/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../database.dart';
import '../mappers.dart';

class DriftTaskRepository implements TaskRepository {
  DriftTaskRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Task>> watchAll() {
    final query = _db.select(_db.taskRows)
      ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]);
    return query.watch().map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  @override
  Future<List<Task>> getAll() async {
    final query = _db.select(_db.taskRows)
      ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]);
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Stream<List<Task>> watchForCourse(int courseId) {
    final query = _db.select(_db.taskRows)
      ..where((t) => t.courseId.equals(courseId))
      ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]);
    return query.watch().map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  @override
  Future<List<Task>> getForCourse(int courseId) async {
    final query = _db.select(_db.taskRows)
      ..where((t) => t.courseId.equals(courseId))
      ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]);
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<Task?> getById(int id) async {
    final query = _db.select(_db.taskRows)..where((t) => t.id.equals(id));
    final row = await query.getSingleOrNull();
    return row?.toDomain();
  }

  @override
  Future<int> create(Task task) {
    return _db.into(_db.taskRows).insert(taskToCompanion(task));
  }

  @override
  Future<void> update(Task task) async {
    await (_db.update(
      _db.taskRows,
    )..where((t) => t.id.equals(task.id))).write(taskToCompanion(task));
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(_db.taskRows)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> restore(Task task) async {
    await _db
        .into(_db.taskRows)
        .insert(taskToCompanion(task, includeId: true));
  }
}

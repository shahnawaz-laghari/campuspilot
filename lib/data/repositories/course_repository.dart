import 'package:drift/drift.dart';

import '../../domain/models/course.dart';
import '../../domain/repositories/course_repository.dart';
import '../database.dart';
import '../mappers.dart';

class DriftCourseRepository implements CourseRepository {
  DriftCourseRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Course>> watchForSemester(int semesterId) {
    final query = _db.select(_db.courseRows)
      ..where((t) => t.semesterId.equals(semesterId))
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    return query.watch().map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  @override
  Future<List<Course>> getForSemester(int semesterId) async {
    final query = _db.select(_db.courseRows)
      ..where((t) => t.semesterId.equals(semesterId))
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<Course?> getById(int id) async {
    final query = _db.select(_db.courseRows)..where((t) => t.id.equals(id));
    final row = await query.getSingleOrNull();
    return row?.toDomain();
  }

  @override
  Future<int> create(Course course) {
    return _db.into(_db.courseRows).insert(courseToCompanion(course));
  }

  @override
  Future<void> update(Course course) async {
    await (_db.update(
      _db.courseRows,
    )..where((t) => t.id.equals(course.id))).write(courseToCompanion(course));
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(_db.courseRows)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<CourseDeleteCounts> deleteCounts(int courseId) async {
    final tasks = _db.taskRows;
    final taskCount = await (_db.selectOnly(tasks)
          ..addColumns([tasks.id.count()])
          ..where(tasks.courseId.equals(courseId)))
        .map((row) => row.read(tasks.id.count()) ?? 0)
        .getSingle();
    return CourseDeleteCounts(tasks: taskCount);
  }

  @override
  Future<List<int>> copyCoursesFrom(
    int fromSemesterId,
    int toSemesterId,
  ) async {
    final newIds = <int>[];
    await _db.transaction(() async {
      final source = await getForSemester(fromSemesterId);
      for (final course in source) {
        final newId = await create(
          Course(
            semesterId: toSemesterId,
            name: course.name,
            code: course.code,
            creditHours: course.creditHours,
          ),
        );
        newIds.add(newId);
      }
    });
    return newIds;
  }
}

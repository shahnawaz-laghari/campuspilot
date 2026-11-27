import 'package:drift/drift.dart';

import '../../domain/models/course.dart';
import '../../domain/models/grading_category.dart';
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
    final query = _db.select(_db.courseRows)
      ..where((t) => t.id.equals(id));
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
    final slots = _db.classSlotRows;
    final attendance = _db.attendanceRecordRows;

    final taskCount = await (_db.selectOnly(tasks)
          ..addColumns([tasks.id.count()])
          ..where(tasks.courseId.equals(courseId)))
        .map((row) => row.read(tasks.id.count()) ?? 0)
        .getSingle();

    final gradedCount = await (_db.selectOnly(tasks)
          ..addColumns([tasks.id.count()])
          ..where(tasks.courseId.equals(courseId) & tasks.categoryId.isNotNull()))
        .map((row) => row.read(tasks.id.count()) ?? 0)
        .getSingle();

    final attendanceCount = await (_db.selectOnly(attendance)
          ..addColumns([attendance.id.count()])
          ..join([
            innerJoin(slots, slots.id.equalsExp(attendance.classSlotId)),
          ])
          ..where(slots.courseId.equals(courseId)))
        .map((row) => row.read(attendance.id.count()) ?? 0)
        .getSingle();

    return CourseDeleteCounts(
      tasks: taskCount,
      attendanceRecords: attendanceCount,
      gradedItems: gradedCount,
    );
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
            attendanceThreshold: course.attendanceThreshold,
            targetGrade: course.targetGrade,
          ),
        );
        final categories = await (_db.select(_db.gradingCategoryRows)
              ..where((t) => t.courseId.equals(course.id)))
            .get();
        for (final category in categories) {
          await _db.into(_db.gradingCategoryRows).insert(
            gradingCategoryToCompanion(
              GradingCategory(
                courseId: newId,
                name: category.name,
                weight: category.weight,
              ),
            ),
          );
        }
        newIds.add(newId);
      }
    });
    return newIds;
  }
}

class DriftGradingCategoryRepository implements GradingCategoryRepository {
  DriftGradingCategoryRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<GradingCategory>> watchForCourse(int courseId) {
    final query = _db.select(_db.gradingCategoryRows)
      ..where((t) => t.courseId.equals(courseId))
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    return query.watch().map(
      (rows) => rows.map((r) => r.toDomain()).toList(),
    );
  }

  @override
  Future<List<GradingCategory>> getForCourse(int courseId) async {
    final query = _db.select(_db.gradingCategoryRows)
      ..where((t) => t.courseId.equals(courseId))
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<int> create(GradingCategory category) {
    return _db
        .into(_db.gradingCategoryRows)
        .insert(gradingCategoryToCompanion(category));
  }

  @override
  Future<void> update(GradingCategory category) async {
    await (_db.update(
      _db.gradingCategoryRows,
    )..where((t) => t.id.equals(category.id))).write(
      gradingCategoryToCompanion(category),
    );
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(
      _db.gradingCategoryRows,
    )..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> replaceForCourse(
    int courseId,
    List<GradingCategory> categories,
  ) async {
    await _db.transaction(() async {
      await (_db.delete(
        _db.gradingCategoryRows,
      )..where((t) => t.courseId.equals(courseId))).go();
      for (final category in categories) {
        await create(category.copyWith(courseId: courseId));
      }
    });
  }
}

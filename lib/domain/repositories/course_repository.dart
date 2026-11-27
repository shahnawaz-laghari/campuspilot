import '../models/course.dart';
import '../models/grading_category.dart';

/// Counts shown before deleting a course.
class CourseDeleteCounts {
  const CourseDeleteCounts({
    required this.tasks,
    required this.attendanceRecords,
    required this.gradedItems,
  });

  final int tasks;
  final int attendanceRecords;
  final int gradedItems;
}

/// Storage for courses and their grading schemes.
abstract class CourseRepository {
  Stream<List<Course>> watchForSemester(int semesterId);

  Future<List<Course>> getForSemester(int semesterId);

  Future<Course?> getById(int id);

  Future<int> create(Course course);

  Future<void> update(Course course);

  Future<void> delete(int id);

  /// How much related data a delete would remove.
  Future<CourseDeleteCounts> deleteCounts(int courseId);

  /// Copies courses and grading schemes from one semester to another.
  /// Tasks, grades and attendance are not copied. Returns the new course ids.
  Future<List<int>> copyCoursesFrom(int fromSemesterId, int toSemesterId);
}

/// Storage for grading categories (a course's grading scheme).
abstract class GradingCategoryRepository {
  Stream<List<GradingCategory>> watchForCourse(int courseId);

  Future<List<GradingCategory>> getForCourse(int courseId);

  Future<int> create(GradingCategory category);

  Future<void> update(GradingCategory category);

  Future<void> delete(int id);

  /// Replaces the whole scheme for [courseId] in one transaction.
  Future<void> replaceForCourse(
    int courseId,
    List<GradingCategory> categories,
  );
}

import '../models/course.dart';

/// Storage for courses.
abstract class CourseRepository {
  Stream<List<Course>> watchForSemester(int semesterId);

  Future<List<Course>> getForSemester(int semesterId);

  Future<Course?> getById(int id);

  Future<int> create(Course course);

  Future<void> update(Course course);

  Future<void> delete(int id);

  /// How much related data a delete would remove.
  Future<CourseDeleteCounts> deleteCounts(int courseId);

  /// Copies courses from one semester to another. Returns the new course ids.
  Future<List<int>> copyCoursesFrom(int fromSemesterId, int toSemesterId);
}

class CourseDeleteCounts {
  const CourseDeleteCounts({required this.tasks});

  final int tasks;
}

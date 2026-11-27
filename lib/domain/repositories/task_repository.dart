import '../models/task.dart';

/// Storage for tasks.
abstract class TaskRepository {
  Stream<List<Task>> watchAll();

  Future<List<Task>> getAll();

  Stream<List<Task>> watchForCourse(int courseId);

  Future<List<Task>> getForCourse(int courseId);

  Future<Task?> getById(int id);

  /// Inserts [task] and returns its new id.
  Future<int> create(Task task);

  Future<void> update(Task task);

  Future<void> delete(int id);

  /// Re-inserts [task] with its original id (used by Undo after delete).
  Future<void> restore(Task task);
}

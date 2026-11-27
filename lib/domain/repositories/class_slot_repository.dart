import '../models/class_slot.dart';

/// Storage for weekly class slots.
abstract class ClassSlotRepository {
  Stream<List<ClassSlot>> watchAll();

  Future<List<ClassSlot>> getAll();

  Future<List<ClassSlot>> getForCourse(int courseId);

  Future<ClassSlot?> getById(int id);

  Future<int> create(ClassSlot slot);

  Future<void> update(ClassSlot slot);

  Future<void> delete(int id);
}

import '../models/semester.dart';

/// Storage for semesters.
abstract class SemesterRepository {
  Stream<List<Semester>> watchAll();

  Future<List<Semester>> getAll();

  Future<Semester?> getActive();

  /// Inserts [semester] and returns its new id.
  Future<int> create(Semester semester);

  Future<void> update(Semester semester);

  Future<void> delete(int id);

  /// Marks [id] active and every other semester inactive.
  Future<void> setActive(int id);
}

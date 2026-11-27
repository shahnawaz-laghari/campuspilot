import 'package:drift/drift.dart';

import '../../domain/models/semester.dart';
import '../../domain/repositories/semester_repository.dart';
import '../database.dart';
import '../mappers.dart';

class DriftSemesterRepository implements SemesterRepository {
  DriftSemesterRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Semester>> watchAll() {
    final query = _db.select(_db.semesterRows)
      ..orderBy([(t) => OrderingTerm.desc(t.startDate)]);
    return query.watch().map(
      (rows) => rows.map((r) => r.toDomain()).toList(),
    );
  }

  @override
  Future<List<Semester>> getAll() async {
    final rows = await _db.select(_db.semesterRows).get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<Semester?> getActive() async {
    final query = _db.select(_db.semesterRows)
      ..where((t) => t.isActive.equals(true))
      ..limit(1);
    final row = await query.getSingleOrNull();
    return row?.toDomain();
  }

  @override
  Future<int> create(Semester semester) {
    return _db
        .into(_db.semesterRows)
        .insert(semesterToCompanion(semester));
  }

  @override
  Future<void> update(Semester semester) async {
    await (_db.update(
      _db.semesterRows,
    )..where((t) => t.id.equals(semester.id))).write(
      semesterToCompanion(semester),
    );
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(
      _db.semesterRows,
    )..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> setActive(int id) async {
    await _db.transaction(() async {
      await _db.update(_db.semesterRows).write(
        const SemesterRowsCompanion(isActive: Value(false)),
      );
      await (_db.update(
        _db.semesterRows,
      )..where((t) => t.id.equals(id))).write(
        const SemesterRowsCompanion(isActive: Value(true)),
      );
    });
  }
}

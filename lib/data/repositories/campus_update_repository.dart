import 'package:drift/drift.dart';

import '../../domain/models/campus_update.dart';
import '../../domain/repositories/campus_update_repository.dart';
import '../database.dart';
import '../mappers.dart';

class DriftCampusUpdateRepository implements CampusUpdateRepository {
  DriftCampusUpdateRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<CampusUpdate>> watchAll() {
    final query = _db.select(_db.campusUpdateRows)
      ..orderBy([(t) => OrderingTerm.asc(t.date)]);
    return query.watch().map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  @override
  Future<List<CampusUpdate>> getAll() async {
    final rows = await _db.select(_db.campusUpdateRows).get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<List<CampusUpdate>> getForDate(String date) async {
    final query = _db.select(_db.campusUpdateRows)
      ..where((t) => t.date.equals(date));
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<CampusUpdate?> getForSlotOnDate(int classSlotId, String date) async {
    final query = _db.select(_db.campusUpdateRows)
      ..where((t) => t.classSlotId.equals(classSlotId) & t.date.equals(date))
      ..limit(1);
    final row = await query.getSingleOrNull();
    return row?.toDomain();
  }

  @override
  Future<int> create(CampusUpdate update) {
    return _db
        .into(_db.campusUpdateRows)
        .insert(campusUpdateToCompanion(update));
  }

  @override
  Future<void> update(CampusUpdate update) async {
    await (_db.update(
      _db.campusUpdateRows,
    )..where((t) => t.id.equals(update.id))).write(
      campusUpdateToCompanion(update),
    );
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(
      _db.campusUpdateRows,
    )..where((t) => t.id.equals(id))).go();
  }
}

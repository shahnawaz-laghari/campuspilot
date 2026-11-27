import 'package:drift/drift.dart';

import '../../domain/models/class_slot.dart';
import '../../domain/models/attendance_record.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../../domain/repositories/class_slot_repository.dart';
import '../database.dart';
import '../mappers.dart';

class DriftClassSlotRepository implements ClassSlotRepository {
  DriftClassSlotRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<ClassSlot>> watchAll() {
    final query = _db.select(_db.classSlotRows)
      ..orderBy([
        (t) => OrderingTerm.asc(t.weekday),
        (t) => OrderingTerm.asc(t.startMinutes),
      ]);
    return query.watch().map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  @override
  Future<List<ClassSlot>> getAll() async {
    final query = _db.select(_db.classSlotRows)
      ..orderBy([
        (t) => OrderingTerm.asc(t.weekday),
        (t) => OrderingTerm.asc(t.startMinutes),
      ]);
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<List<ClassSlot>> getForCourse(int courseId) async {
    final query = _db.select(_db.classSlotRows)
      ..where((t) => t.courseId.equals(courseId));
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<ClassSlot?> getById(int id) async {
    final query = _db.select(_db.classSlotRows)
      ..where((t) => t.id.equals(id));
    final row = await query.getSingleOrNull();
    return row?.toDomain();
  }

  @override
  Future<int> create(ClassSlot slot) {
    return _db.into(_db.classSlotRows).insert(classSlotToCompanion(slot));
  }

  @override
  Future<void> update(ClassSlot slot) async {
    await (_db.update(
      _db.classSlotRows,
    )..where((t) => t.id.equals(slot.id))).write(classSlotToCompanion(slot));
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(_db.classSlotRows)..where((t) => t.id.equals(id))).go();
  }
}

class DriftAttendanceRepository implements AttendanceRepository {
  DriftAttendanceRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<AttendanceRecord>> watchAll() {
    final query = _db.select(_db.attendanceRecordRows);
    return query.watch().map(
      (rows) => rows.map((r) => r.toDomain()).toList(),
    );
  }

  @override
  Future<List<AttendanceRecord>> getAll() async {
    final rows = await _db.select(_db.attendanceRecordRows).get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<List<AttendanceRecord>> getForSlot(int classSlotId) async {
    final query = _db.select(_db.attendanceRecordRows)
      ..where((t) => t.classSlotId.equals(classSlotId));
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<List<AttendanceRecord>> getForSlots(
    Iterable<int> classSlotIds,
  ) async {
    final ids = classSlotIds.toList();
    if (ids.isEmpty) return const [];
    final query = _db.select(_db.attendanceRecordRows)
      ..where((t) => t.classSlotId.isIn(ids));
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<void> upsert(AttendanceRecord record) async {
    await _db.into(_db.attendanceRecordRows).insert(
      attendanceToCompanion(record),
      onConflict: DoUpdate(
        (old) => AttendanceRecordRowsCompanion(
          status: Value(record.status.name),
        ),
        target: [
          _db.attendanceRecordRows.classSlotId,
          _db.attendanceRecordRows.date,
        ],
      ),
    );
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(
      _db.attendanceRecordRows,
    )..where((t) => t.id.equals(id))).go();
  }
}

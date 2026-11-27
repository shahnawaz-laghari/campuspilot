import '../models/attendance_record.dart';

/// Storage for attendance. There is at most one record per (slot, date).
abstract class AttendanceRepository {
  Stream<List<AttendanceRecord>> watchAll();

  Future<List<AttendanceRecord>> getAll();

  Future<List<AttendanceRecord>> getForSlot(int classSlotId);

  Future<List<AttendanceRecord>> getForSlots(Iterable<int> classSlotIds);

  /// Inserts or replaces the record for (classSlotId, date).
  Future<void> upsert(AttendanceRecord record);

  Future<void> delete(int id);
}

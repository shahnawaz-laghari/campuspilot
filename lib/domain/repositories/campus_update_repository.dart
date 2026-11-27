import '../models/campus_update.dart';

/// Storage for per-date campus updates.
abstract class CampusUpdateRepository {
  Stream<List<CampusUpdate>> watchAll();

  Future<List<CampusUpdate>> getAll();

  Future<List<CampusUpdate>> getForDate(String date);

  Future<CampusUpdate?> getForSlotOnDate(int classSlotId, String date);

  Future<int> create(CampusUpdate update);

  Future<void> update(CampusUpdate update);

  Future<void> delete(int id);
}

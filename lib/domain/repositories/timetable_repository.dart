import 'dart:typed_data';

/// Stores one picture of the student's timetable on the device.
abstract class TimetableRepository {
  Future<Uint8List?> load();

  Future<void> save(Uint8List bytes);

  Future<void> clear();
}

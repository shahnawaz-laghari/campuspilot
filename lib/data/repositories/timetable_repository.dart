import 'dart:typed_data';

import '../../domain/repositories/timetable_repository.dart';
import '../file_storage.dart';

class LocalTimetableRepository implements TimetableRepository {
  LocalTimetableRepository(this._storage);

  final FileStorage _storage;

  static const _path = 'timetable/picture';

  @override
  Future<Uint8List?> load() async {
    try {
      final bytes = await _storage
          .read(_path)
          .timeout(const Duration(seconds: 3));
      return bytes.isEmpty ? null : bytes;
    } on Object {
      // A missing or slow file is treated as "no picture yet"; the UI stays
      // usable and the user can add one immediately.
      return null;
    }
  }

  @override
  Future<void> save(Uint8List bytes) => _storage.write(_path, bytes);

  @override
  Future<void> clear() => _storage.delete(_path);
}

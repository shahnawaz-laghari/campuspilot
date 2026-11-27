import 'dart:typed_data';

import '../../domain/repositories/timetable_repository.dart';
import '../file_storage.dart';

class LocalTimetableRepository implements TimetableRepository {
  LocalTimetableRepository(this._storage);

  final FileStorage _storage;

  static const _path = 'timetable/picture';

  @override
  Future<Uint8List?> load() async {
    final bytes = await _storage.read(_path);
    return bytes.isEmpty ? null : bytes;
  }

  @override
  Future<void> save(Uint8List bytes) => _storage.write(_path, bytes);

  @override
  Future<void> clear() => _storage.delete(_path);
}

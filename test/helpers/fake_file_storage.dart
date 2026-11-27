import 'dart:typed_data';

import 'package:campuspilot_app/data/file_storage.dart';

/// In-memory [FileStorage] for tests.
class FakeFileStorage implements FileStorage {
  final files = <String, Uint8List>{};

  @override
  Future<String> write(String relativePath, Uint8List bytes) async {
    files[relativePath] = Uint8List.fromList(bytes);
    return relativePath;
  }

  @override
  Future<Uint8List> read(String relativePath) async =>
      files[relativePath] ?? Uint8List(0);

  @override
  Future<String> resolvePath(String relativePath) async => relativePath;

  @override
  Future<void> delete(String relativePath) async {
    files.remove(relativePath);
  }
}

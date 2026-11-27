import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'file_storage_interface.dart';

/// Stores files under the app's documents directory on native platforms.
class LocalFileStorage implements FileStorage {
  LocalFileStorage({SharedPreferences? prefs});

  static const _folderName = 'campuspilot_files';

  Future<Directory> get _root async {
    final documents = await getApplicationDocumentsDirectory();
    return Directory(p.join(documents.path, _folderName));
  }

  String _relative(String path) =>
      path.replaceAll(RegExp(r'[^A-Za-z0-9._/\-]'), '_');

  Future<File> _file(String relativePath) async =>
      File(p.join((await _root).path, _relative(relativePath)));

  @override
  Future<String> write(String relativePath, Uint8List bytes) async {
    final file = await _file(relativePath);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  @override
  Future<Uint8List> read(String relativePath) =>
      _file(relativePath).then((file) => file.readAsBytes());

  @override
  Future<String> resolvePath(String relativePath) =>
      _file(relativePath).then((file) => file.path);

  @override
  Future<void> delete(String relativePath) async {
    final file = await _file(relativePath);
    if (await file.exists()) await file.delete();
  }
}

import 'dart:convert';
import 'dart:typed_data';

import 'package:shared_preferences/shared_preferences.dart';

import 'file_storage_interface.dart';

/// Browser storage. SharedPreferences maps to localStorage on web, so document
/// bytes survive a page reload (within the browser's storage quota).
class LocalFileStorage implements FileStorage {
  LocalFileStorage({SharedPreferences? prefs});

  String _key(String path) => 'campuspilot.file.$path';

  @override
  Future<String> write(String relativePath, Uint8List bytes) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key(relativePath), base64Encode(bytes));
    return relativePath;
  }

  @override
  Future<Uint8List> read(String relativePath) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = prefs.getString(_key(relativePath));
    if (encoded == null) return Uint8List(0);
    return base64Decode(encoded);
  }

  @override
  Future<String> resolvePath(String relativePath) async => relativePath;

  @override
  Future<void> delete(String relativePath) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key(relativePath));
  }
}

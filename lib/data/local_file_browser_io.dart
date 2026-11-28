import 'dart:io';

import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

import 'local_file_browser_interface.dart';

/// Optional all-files-access browser for devices where the SAF picker is
/// broken. Permission is requested explicitly and re-checked on every list.
class NativeLocalFileBrowser implements LocalFileBrowser {
  const NativeLocalFileBrowser();

  static const _channel = MethodChannel('campuspilot/document_picker');

  @override
  Future<bool> ensurePermission() async {
    final status = await Permission.manageExternalStorage.status;
    if (status.isGranted) return true;
    final requested = await Permission.manageExternalStorage.request();
    if (requested.isGranted) return true;
    await openAppSettings();
    return false;
  }

  @override
  Future<Map<String, String>> storageRoots() async {
    final raw = await _channel.invokeMapMethod<String, String>('storageRoots');
    return raw ?? const <String, String>{};
  }

  @override
  Future<List<LocalFileEntry>> list(String path) async {
    final directory = Directory(path);
    if (!await directory.exists()) return const [];

    final entries = <LocalFileEntry>[];
    await for (final entity in directory.list()) {
      final name = entity.path.split(RegExp(r'[\\/]')).last;
      // Hide restricted/system locations instead of repeatedly throwing.
      if (name.startsWith('.') || name == 'Android') continue;
      try {
        final stat = await entity.stat();
        entries.add(
          LocalFileEntry(
            name: name,
            path: entity.path,
            isDirectory: stat.type == FileSystemEntityType.directory,
            size: stat.size,
            modifiedTime: stat.modified.millisecondsSinceEpoch,
          ),
        );
      } on Object {
        // Skip entries that disappear or cannot be stat'ed.
      }
    }
    entries.sort((a, b) {
      if (a.isDirectory != b.isDirectory) return a.isDirectory ? -1 : 1;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return entries;
  }

  @override
  Future<Uint8List> read(String path) => File(path).readAsBytes();
}

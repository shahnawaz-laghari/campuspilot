import 'dart:typed_data';

import 'local_file_browser_interface.dart';

class NativeLocalFileBrowser implements LocalFileBrowser {
  const NativeLocalFileBrowser();

  @override
  Future<bool> ensurePermission() async => false;

  @override
  Future<Map<String, String>> storageRoots() async =>
      const <String, String>{};

  @override
  Future<List<LocalFileEntry>> list(String path) async => const [];

  @override
  Future<Uint8List> read(String path) async => Uint8List(0);
}

import 'dart:typed_data';

class LocalFileEntry {
  const LocalFileEntry({
    required this.name,
    required this.path,
    required this.isDirectory,
    required this.size,
    required this.modifiedTime,
  });

  final String name;
  final String path;
  final bool isDirectory;
  final int size;
  final int modifiedTime;
}

abstract class LocalFileBrowser {
  Future<bool> ensurePermission();

  Future<Map<String, String>> storageRoots();

  Future<List<LocalFileEntry>> list(String path);

  Future<Uint8List> read(String path);
}

import 'dart:typed_data';

/// A file chosen by the user from device storage.
class PickedDocument {
  const PickedDocument({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;
}

/// One entry returned by the SAF folder browser.
class StorageEntry {
  const StorageEntry({
    required this.id,
    required this.name,
    required this.uri,
    required this.isDirectory,
    required this.size,
    required this.modifiedTime,
    this.mimeType,
  });

  final String id;
  final String name;
  final String uri;
  final bool isDirectory;
  final int size;
  final int modifiedTime;
  final String? mimeType;
}

abstract class DocumentPicker {
  Future<List<PickedDocument>> pick();

  Future<String?> pickFolder();

  Future<List<StorageEntry>> listFolder({
    required String treeUri,
    String? parentId,
  });

  Future<List<PickedDocument>> copyDocuments(List<String> uris);
}

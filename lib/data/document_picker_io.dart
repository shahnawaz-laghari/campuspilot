import 'dart:io';

import 'package:flutter/services.dart';

import 'document_picker_interface.dart';

/// Uses the native SAF bridge that opens directly in Downloads.
class NativeDocumentPicker implements DocumentPicker {
  const NativeDocumentPicker();

  static const _channel = MethodChannel('campuspilot/document_picker');

  @override
  Future<List<PickedDocument>> pick() async {
    final paths =
        await _channel.invokeListMethod<String>('pickDocuments') ??
        const <String>[];
    return _readPaths(paths);
  }

  @override
  Future<String?> pickFolder() =>
      _channel.invokeMethod<String>('pickFolder');

  @override
  Future<List<StorageEntry>> listFolder({
    required String treeUri,
    String? parentId,
  }) async {
    final raw =
        await _channel.invokeListMethod<Map<dynamic, dynamic>>(
          'listFolder',
          <String, Object?>{
            'treeUri': treeUri,
            'parentId': parentId,
          },
        ) ??
        const [];
    return [
      for (final item in raw)
        StorageEntry(
          id: item['id'] as String,
          name: item['name'] as String,
          uri: item['uri'] as String,
          isDirectory: item['isDirectory'] as bool,
          size: (item['size'] as num?)?.toInt() ?? 0,
          modifiedTime: (item['modifiedTime'] as num?)?.toInt() ?? 0,
          mimeType: item['mimeType'] as String?,
        ),
    ];
  }

  @override
  Future<List<PickedDocument>> copyDocuments(List<String> uris) async {
    final paths =
        await _channel.invokeListMethod<String>('copyDocuments', uris) ??
        const <String>[];
    return _readPaths(paths);
  }

  Future<List<PickedDocument>> _readPaths(List<String> paths) async {
    final picked = <PickedDocument>[];
    for (final path in paths) {
      final bytes = await File(path).readAsBytes();
      final name = path.split(RegExp(r'[\\/]')).last.replaceFirst(
        RegExp(r'^picked_\d+_\d+_'),
        '',
      );
      picked.add(PickedDocument(name: name, bytes: bytes));
    }
    return picked;
  }
}

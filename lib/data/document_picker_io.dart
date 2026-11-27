import 'dart:io';

import 'package:flutter/services.dart';

import 'document_picker_interface.dart';

/// Uses the native Android picker that opens directly in Downloads.
class NativeDocumentPicker implements DocumentPicker {
  const NativeDocumentPicker();

  static const _channel = MethodChannel('campuspilot/document_picker');

  @override
  Future<List<PickedDocument>> pick() async {
    final paths =
        await _channel.invokeListMethod<String>('pickDocuments') ??
        const <String>[];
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

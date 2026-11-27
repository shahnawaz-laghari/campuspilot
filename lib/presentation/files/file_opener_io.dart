import 'dart:typed_data';

import 'package:open_filex/open_filex.dart';

/// Hands the file to the operating system, which shows the app chooser for the
/// detected MIME type (PDF, Word, image, ...).
Future<void> openDocument({
  required String path,
  required String name,
  required String? mimeType,
  required Uint8List bytes,
}) async {
  final result = await OpenFilex.open(path, type: mimeType);
  if (result.type != ResultType.done) {
    throw StateError(result.message.isEmpty ? 'Open failed' : result.message);
  }
}

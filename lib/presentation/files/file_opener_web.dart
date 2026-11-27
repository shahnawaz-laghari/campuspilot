import 'dart:typed_data';

import 'package:share_plus/share_plus.dart';

/// Browsers cannot launch native viewers. Share/download the bytes so the user
/// can open the file with their own application.
Future<void> openDocument({
  required String path,
  required String name,
  required String? mimeType,
  required Uint8List bytes,
}) async {
  await SharePlus.instance.share(
    ShareParams(
      files: [
        XFile.fromData(bytes, name: name, mimeType: mimeType),
      ],
      subject: name,
    ),
  );
}

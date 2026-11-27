import 'package:share_plus/share_plus.dart';

/// On the web the system share sheet takes text directly; no file API exists.
Future<void> shareBackupText(String content, String fileName) async {
  await SharePlus.instance.share(
    ShareParams(text: content, subject: fileName),
  );
}

import 'package:file_picker/file_picker.dart';

import 'document_picker_interface.dart';

class NativeDocumentPicker implements DocumentPicker {
  const NativeDocumentPicker();

  @override
  Future<List<PickedDocument>> pick() async {
    final files = await FilePicker.pickFiles(type: FileType.any);
    final picked = <PickedDocument>[];
    for (final file in files) {
      picked.add(
        PickedDocument(
          name: file.name,
          bytes: await file.readAsBytes(),
        ),
      );
    }
    return picked;
  }
}

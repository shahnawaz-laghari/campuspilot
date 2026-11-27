import 'dart:typed_data';

/// A file chosen by the user from device storage.
class PickedDocument {
  const PickedDocument({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;
}

abstract class DocumentPicker {
  Future<List<PickedDocument>> pick();
}

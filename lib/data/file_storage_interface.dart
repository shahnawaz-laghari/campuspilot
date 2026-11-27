import 'dart:typed_data';

/// Cross-platform storage for document bytes.
abstract class FileStorage {
  /// Writes [bytes] at [relativePath] and returns a platform path/uri.
  Future<String> write(String relativePath, Uint8List bytes);

  Future<Uint8List> read(String relativePath);

  /// Returns a path the platform can hand to an external viewer.
  Future<String> resolvePath(String relativePath);

  Future<void> delete(String relativePath);
}

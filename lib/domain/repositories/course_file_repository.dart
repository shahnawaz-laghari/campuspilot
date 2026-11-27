import 'dart:typed_data';

import '../models/course_file.dart';
import '../models/course_folder.dart';

/// Storage for a course's folder tree and documents.
abstract class CourseFileRepository {
  Stream<List<CourseFolder>> watchFolders(int courseId);

  Stream<List<CourseFile>> watchFiles(int courseId);

  Future<List<CourseFolder>> getFolders(int courseId);

  Future<List<CourseFile>> getFiles(int courseId);

  Future<int> createFolder(CourseFolder folder);

  Future<void> renameFolder(int id, String name);

  /// Deletes a folder and everything below it, including stored bytes.
  Future<void> deleteFolder(int id);

  /// Writes [bytes] to local storage and returns the saved metadata.
  Future<CourseFile> addFile({
    required int courseId,
    required int? folderId,
    required String name,
    required Uint8List bytes,
    String? mimeType,
    required DateTime nowUtc,
  });

  Future<Uint8List> readFile(int id);

  /// Absolute platform path (or browser key) for opening in an external app.
  Future<String> localPath(int id);

  Future<void> renameFile(int id, String name);

  Future<void> deleteFile(int id);
}

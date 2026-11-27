import 'dart:typed_data';

import 'package:campuspilot_app/domain/models/course_file.dart';
import 'package:campuspilot_app/domain/models/course_folder.dart';
import 'package:campuspilot_app/domain/repositories/course_file_repository.dart';

/// No-op repository for widget tests that only render the Files tab.
class FakeCourseFileRepository implements CourseFileRepository {
  @override
  Future<CourseFile> addFile({
    required int courseId,
    required int? folderId,
    required String name,
    required Uint8List bytes,
    String? mimeType,
    required DateTime nowUtc,
  }) async {
    return CourseFile(
      courseId: courseId,
      folderId: folderId,
      name: name,
      storedPath: name,
      sizeBytes: bytes.length,
      mimeType: mimeType,
      createdAt: nowUtc,
    );
  }

  @override
  Future<int> createFolder(CourseFolder folder) async => 1;

  @override
  Future<void> deleteFile(int id) async {}

  @override
  Future<void> deleteFolder(int id) async {}

  @override
  Future<List<CourseFile>> getFiles(int courseId) async => const [];

  @override
  Future<List<CourseFolder>> getFolders(int courseId) async => const [];

  @override
  Future<String> localPath(int id) async => '';

  @override
  Future<Uint8List> readFile(int id) async => Uint8List(0);

  @override
  Future<void> renameFile(int id, String name) async {}

  @override
  Future<void> renameFolder(int id, String name) async {}

  @override
  Stream<List<CourseFile>> watchFiles(int courseId) => Stream.value(const []);

  @override
  Stream<List<CourseFolder>> watchFolders(int courseId) =>
      Stream.value(const []);
}

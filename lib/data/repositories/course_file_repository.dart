import 'package:drift/drift.dart';

import '../../domain/models/course_file.dart';
import '../../domain/models/course_folder.dart';
import '../../domain/repositories/course_file_repository.dart';
import '../database.dart';
import '../file_storage.dart';
import '../mappers.dart';

class DriftCourseFileRepository implements CourseFileRepository {
  DriftCourseFileRepository(this._db, this._storage);

  final AppDatabase _db;
  final FileStorage _storage;

  @override
  Stream<List<CourseFolder>> watchFolders(int courseId) {
    final query = _db.select(_db.courseFolderRows)
      ..where((t) => t.courseId.equals(courseId))
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    return query.watch().map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  @override
  Stream<List<CourseFile>> watchFiles(int courseId) {
    final query = _db.select(_db.courseFileRows)
      ..where((t) => t.courseId.equals(courseId))
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    return query.watch().map((rows) => rows.map((r) => r.toDomain()).toList());
  }

  @override
  Future<List<CourseFolder>> getFolders(int courseId) async {
    final query = _db.select(_db.courseFolderRows)
      ..where((t) => t.courseId.equals(courseId))
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<List<CourseFile>> getFiles(int courseId) async {
    final query = _db.select(_db.courseFileRows)
      ..where((t) => t.courseId.equals(courseId))
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    final rows = await query.get();
    return rows.map((r) => r.toDomain()).toList();
  }

  @override
  Future<int> createFolder(CourseFolder folder) {
    return _db
        .into(_db.courseFolderRows)
        .insert(courseFolderToCompanion(folder));
  }

  @override
  Future<void> renameFolder(int id, String name) async {
    await (_db.update(_db.courseFolderRows)..where((t) => t.id.equals(id))).write(
      CourseFolderRowsCompanion(name: Value(name)),
    );
  }

  @override
  Future<void> deleteFolder(int id) async {
    final folder = await (_db.select(_db.courseFolderRows)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (folder == null) return;

    final all = await getFolders(folder.courseId);
    final ids = <int>{id};
    var changed = true;
    while (changed) {
      changed = false;
      for (final candidate in all) {
        final parent = candidate.parentId;
        if (parent != null && ids.contains(parent) && ids.add(candidate.id)) {
          changed = true;
        }
      }
    }

    final files = await getFiles(folder.courseId);
    for (final file in files) {
      final folderId = file.folderId;
      if (folderId != null && ids.contains(folderId)) {
        await _storage.delete(file.storedPath);
      }
    }

    // Cascade removes file metadata; folder rows have no self-reference, so
    // every descendant must be deleted explicitly.
    await (_db.delete(_db.courseFolderRows)
          ..where((t) => t.id.isIn(ids)))
        .go();
  }

  @override
  Future<CourseFile> addFile({
    required int courseId,
    required int? folderId,
    required String name,
    required Uint8List bytes,
    String? mimeType,
    required DateTime nowUtc,
  }) async {
    final safeName = name.replaceAll(RegExp(r'[^A-Za-z0-9._\-]'), '_');
    final unique = '${nowUtc.microsecondsSinceEpoch}_$safeName';
    final relativePath = folderId == null
        ? 'courses/$courseId/root/$unique'
        : 'courses/$courseId/folders/$folderId/$unique';

    await _storage.write(relativePath, bytes);
    try {
      final id = await _db.into(_db.courseFileRows).insert(
        CourseFileRowsCompanion(
          courseId: Value(courseId),
          folderId: Value(folderId),
          name: Value(name),
          storedPath: Value(relativePath),
          sizeBytes: Value(bytes.length),
          mimeType: Value(mimeType),
          createdAt: Value(nowUtc.toUtc()),
        ),
      );
      return CourseFile(
        id: id,
        courseId: courseId,
        folderId: folderId,
        name: name,
        storedPath: relativePath,
        sizeBytes: bytes.length,
        mimeType: mimeType,
        createdAt: nowUtc.toUtc(),
      );
    } on Object {
      await _storage.delete(relativePath);
      rethrow;
    }
  }

  @override
  Future<Uint8List> readFile(int id) async {
    final row = await (_db.select(_db.courseFileRows)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return Uint8List(0);
    return _storage.read(row.storedPath);
  }

  @override
  Future<String> localPath(int id) async {
    final row = await (_db.select(_db.courseFileRows)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return '';
    return _storage.resolvePath(row.storedPath);
  }

  @override
  Future<void> renameFile(int id, String name) async {
    await (_db.update(_db.courseFileRows)..where((t) => t.id.equals(id))).write(
      CourseFileRowsCompanion(name: Value(name)),
    );
  }

  @override
  Future<void> deleteFile(int id) async {
    final row = await (_db.select(_db.courseFileRows)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return;
    await _storage.delete(row.storedPath);
    await (_db.delete(_db.courseFileRows)..where((t) => t.id.equals(id))).go();
  }
}

import '../../domain/repositories/backup_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/services/backup_codec.dart';
import '../database.dart';
import '../mappers.dart';

class DriftBackupRepository implements BackupRepository {
  DriftBackupRepository(this._db, this._settings);

  final AppDatabase _db;
  final SettingsRepository _settings;

  @override
  Future<String> exportJson() async {
    final data = BackupData(
      exportedAt: DateTime.now().toUtc(),
      semesters: (await _db.select(_db.semesterRows).get())
          .map((r) => r.toDomain())
          .toList(),
      courses: (await _db.select(_db.courseRows).get())
          .map((r) => r.toDomain())
          .toList(),
      tasks: (await _db.select(_db.taskRows).get())
          .map((r) => r.toDomain())
          .toList(),
      exams: (await _db.select(_db.examRows).get())
          .map((r) => r.toDomain())
          .toList(),
      examTopics: (await _db.select(_db.examTopicRows).get())
          .map((r) => r.toDomain())
          .toList(),
      folders: (await _db.select(_db.courseFolderRows).get())
          .map((r) => r.toDomain())
          .toList(),
      files: (await _db.select(_db.courseFileRows).get())
          .map((r) => r.toDomain())
          .toList(),
      settings: await _settings.load(),
    );
    return encodeBackup(data);
  }

  @override
  Future<void> importJson(String json) async {
    final data = decodeBackup(json);

    await _db.transaction(() async {
      await _db.delete(_db.examTopicRows).go();
      await _db.delete(_db.examRows).go();
      await _db.delete(_db.taskRows).go();
      // Explicitly clear document metadata before the courses cascade away.
      await _db.delete(_db.courseFileRows).go();
      await _db.delete(_db.courseFolderRows).go();
      await _db.delete(_db.courseRows).go();
      await _db.delete(_db.semesterRows).go();

      for (final e in data.semesters) {
        await _db
            .into(_db.semesterRows)
            .insert(semesterToCompanion(e, includeId: true));
      }
      for (final e in data.courses) {
        await _db
            .into(_db.courseRows)
            .insert(courseToCompanion(e, includeId: true));
      }
      for (final e in data.tasks) {
        await _db
            .into(_db.taskRows)
            .insert(taskToCompanion(e, includeId: true));
      }
      for (final e in data.exams) {
        await _db
            .into(_db.examRows)
            .insert(examToCompanion(e, includeId: true));
      }
      for (final e in data.examTopics) {
        await _db
            .into(_db.examTopicRows)
            .insert(examTopicToCompanion(e, includeId: true));
      }
      // Restore folder/file metadata so the document library survives a
      // restore. Bytes remain on the device and are intentionally excluded.
      for (final e in data.folders) {
        await _db
            .into(_db.courseFolderRows)
            .insert(courseFolderToCompanion(e, includeId: true));
      }
      for (final e in data.files) {
        await _db
            .into(_db.courseFileRows)
            .insert(courseFileToCompanion(e, includeId: true));
      }
    });

    await _settings.save(data.settings);
  }

  @override
  Future<String> exportTasksCsv() async {
    final courses = {
      for (final c in await _db.select(_db.courseRows).get()) c.id: c.code,
    };
    final tasks = await _db.select(_db.taskRows).get();
    final buffer = StringBuffer(
      'id,course,title,type,dueAt,status,priority\r\n',
    );
    for (final t in tasks) {
      buffer.writeln(
        [
          t.id,
          _csv(courses[t.courseId] ?? ''),
          _csv(t.title),
          t.type,
          _csv(t.dueAt.toUtc().toIso8601String()),
          t.status,
          t.priority,
        ].join(','),
      );
    }
    return buffer.toString();
  }

  String _csv(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }
}

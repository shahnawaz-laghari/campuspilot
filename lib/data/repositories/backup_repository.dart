import '../../domain/repositories/backup_repository.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../domain/services/backup_codec.dart';
import '../database.dart';
import '../mappers.dart';

/// Exports the whole database as JSON/CSV and restores a JSON backup.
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
      categories: (await _db.select(_db.gradingCategoryRows).get())
          .map((r) => r.toDomain())
          .toList(),
      tasks: (await _db.select(_db.taskRows).get())
          .map((r) => r.toDomain())
          .toList(),
      classSlots: (await _db.select(_db.classSlotRows).get())
          .map((r) => r.toDomain())
          .toList(),
      attendance: (await _db.select(_db.attendanceRecordRows).get())
          .map((r) => r.toDomain())
          .toList(),
      campusUpdates: (await _db.select(_db.campusUpdateRows).get())
          .map((r) => r.toDomain())
          .toList(),
      exams: (await _db.select(_db.examRows).get())
          .map((r) => r.toDomain())
          .toList(),
      examTopics: (await _db.select(_db.examTopicRows).get())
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
      // Delete in dependency order; cascade would handle most of this, but
      // doing it explicitly keeps the import deterministic.
      await _db.delete(_db.examTopicRows).go();
      await _db.delete(_db.examRows).go();
      await _db.delete(_db.campusUpdateRows).go();
      await _db.delete(_db.attendanceRecordRows).go();
      await _db.delete(_db.classSlotRows).go();
      await _db.delete(_db.taskRows).go();
      await _db.delete(_db.gradingCategoryRows).go();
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
      for (final e in data.categories) {
        await _db
            .into(_db.gradingCategoryRows)
            .insert(gradingCategoryToCompanion(e, includeId: true));
      }
      for (final e in data.tasks) {
        await _db
            .into(_db.taskRows)
            .insert(taskToCompanion(e, includeId: true));
      }
      for (final e in data.classSlots) {
        await _db
            .into(_db.classSlotRows)
            .insert(classSlotToCompanion(e, includeId: true));
      }
      for (final e in data.attendance) {
        await _db
            .into(_db.attendanceRecordRows)
            .insert(attendanceToCompanion(e, includeId: true));
      }
      for (final e in data.campusUpdates) {
        await _db
            .into(_db.campusUpdateRows)
            .insert(campusUpdateToCompanion(e, includeId: true));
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
      'id,course,title,type,dueAt,status,priority,score,maxScore\r\n',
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
          t.score ?? '',
          t.maxScore ?? '',
        ].join(','),
      );
    }
    return buffer.toString();
  }

  @override
  Future<String> exportGradesCsv() async {
    final courses = {
      for (final c in await _db.select(_db.courseRows).get()) c.id: c.code,
    };
    final categories = {
      for (final c in await _db.select(_db.gradingCategoryRows).get())
        c.id: c.name,
    };
    final taskRows = await _db.select(_db.taskRows).get();
    final buffer = StringBuffer(
      'course,category,task,score,maxScore,percent\r\n',
    );
    for (final t in taskRows) {
      if (t.categoryId == null || t.score == null || t.maxScore == null) {
        continue;
      }
      final percent = t.maxScore! > 0 ? t.score! / t.maxScore! * 100 : null;
      buffer.writeln(
        [
          _csv(courses[t.courseId] ?? ''),
          _csv(categories[t.categoryId] ?? ''),
          _csv(t.title),
          t.score,
          t.maxScore,
          percent == null ? '' : percent.toStringAsFixed(1),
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

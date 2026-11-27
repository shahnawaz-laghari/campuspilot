import 'package:drift/drift.dart';

import '../domain/models/app_settings.dart' as domain;
import '../domain/models/attendance_record.dart' as domain;
import '../domain/models/campus_update.dart' as domain;
import '../domain/models/class_slot.dart' as domain;
import '../domain/models/course.dart' as domain;
import '../domain/models/course_file.dart' as domain;
import '../domain/models/course_folder.dart' as domain;
import '../domain/models/enums.dart' as domain;
import '../domain/models/exam.dart' as domain;
import '../domain/models/exam_topic.dart' as domain;
import '../domain/models/grading_category.dart' as domain;
import '../domain/models/semester.dart' as domain;
import '../domain/models/task.dart' as domain;
import 'database.dart';

/// All DateTime columns round-trip through epoch seconds and may come back as
/// local time, so every read is normalised to UTC here.
DateTime _utc(DateTime value) => value.toUtc();

extension SemesterRowMapper on SemesterRow {
  domain.Semester toDomain() => domain.Semester(
    id: id,
    name: name,
    startDate: _utc(startDate),
    endDate: _utc(endDate),
    isActive: isActive,
  );
}

SemesterRowsCompanion semesterToCompanion(
  domain.Semester value, {
  bool includeId = false,
}) {
  return SemesterRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    name: Value(value.name),
    startDate: Value(value.startDate.toUtc()),
    endDate: Value(value.endDate.toUtc()),
    isActive: Value(value.isActive),
  );
}

extension CourseRowMapper on CourseRow {
  domain.Course toDomain() => domain.Course(
    id: id,
    semesterId: semesterId,
    name: name,
    code: code,
    creditHours: creditHours,
    attendanceThreshold: attendanceThreshold,
    targetGrade: targetGrade,
    archived: archived,
  );
}

CourseRowsCompanion courseToCompanion(
  domain.Course value, {
  bool includeId = false,
}) {
  return CourseRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    semesterId: Value(value.semesterId),
    name: Value(value.name),
    code: Value(value.code),
    creditHours: Value(value.creditHours),
    attendanceThreshold: Value(value.attendanceThreshold),
    targetGrade: Value(value.targetGrade),
    archived: Value(value.archived),
  );
}

extension GradingCategoryRowMapper on GradingCategoryRow {
  domain.GradingCategory toDomain() => domain.GradingCategory(
    id: id,
    courseId: courseId,
    name: name,
    weight: weight,
  );
}

GradingCategoryRowsCompanion gradingCategoryToCompanion(
  domain.GradingCategory value, {
  bool includeId = false,
}) {
  return GradingCategoryRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    courseId: Value(value.courseId),
    name: Value(value.name),
    weight: Value(value.weight),
  );
}

extension TaskRowMapper on TaskRow {
  domain.Task toDomain() => domain.Task(
    id: id,
    courseId: courseId,
    title: title,
    type: domain.TaskType.fromName(type),
    dueAt: _utc(dueAt),
    priority: domain.Priority.fromName(priority),
    status: domain.TaskStatus.fromName(status),
    notes: notes,
    effortHours: effortHours,
    categoryId: categoryId,
    score: score,
    maxScore: maxScore,
    reminderEnabled: reminderEnabled,
    createdAt: _utc(createdAt),
    updatedAt: _utc(updatedAt),
    completedAt: completedAt == null ? null : _utc(completedAt!),
  );
}

TaskRowsCompanion taskToCompanion(
  domain.Task value, {
  bool includeId = false,
}) {
  return TaskRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    courseId: Value(value.courseId),
    title: Value(value.title),
    type: Value(value.type.name),
    dueAt: Value(value.dueAt.toUtc()),
    priority: Value(value.priority.name),
    status: Value(value.status.name),
    notes: Value(value.notes),
    effortHours: Value(value.effortHours),
    categoryId: Value(value.categoryId),
    score: Value(value.score),
    maxScore: Value(value.maxScore),
    reminderEnabled: Value(value.reminderEnabled),
    createdAt: Value(value.createdAt.toUtc()),
    updatedAt: Value(value.updatedAt.toUtc()),
    completedAt: Value(value.completedAt?.toUtc()),
  );
}

extension ClassSlotRowMapper on ClassSlotRow {
  domain.ClassSlot toDomain() => domain.ClassSlot(
    id: id,
    courseId: courseId,
    weekday: weekday,
    startMinutes: startMinutes,
    endMinutes: endMinutes,
    room: room,
    type: domain.ClassType.fromName(type),
  );
}

ClassSlotRowsCompanion classSlotToCompanion(
  domain.ClassSlot value, {
  bool includeId = false,
}) {
  return ClassSlotRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    courseId: Value(value.courseId),
    weekday: Value(value.weekday),
    startMinutes: Value(value.startMinutes),
    endMinutes: Value(value.endMinutes),
    room: Value(value.room),
    type: Value(value.type.name),
  );
}

extension AttendanceRecordRowMapper on AttendanceRecordRow {
  domain.AttendanceRecord toDomain() => domain.AttendanceRecord(
    id: id,
    classSlotId: classSlotId,
    date: date,
    status: domain.AttendanceStatus.fromName(status),
  );
}

AttendanceRecordRowsCompanion attendanceToCompanion(
  domain.AttendanceRecord value, {
  bool includeId = false,
}) {
  return AttendanceRecordRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    classSlotId: Value(value.classSlotId),
    date: Value(value.date),
    status: Value(value.status.name),
  );
}

extension CampusUpdateRowMapper on CampusUpdateRow {
  domain.CampusUpdate toDomain() => domain.CampusUpdate(
    id: id,
    classSlotId: classSlotId,
    taskId: taskId,
    date: date,
    kind: domain.CampusUpdateKind.fromName(kind),
    note: note,
    newStartMinutes: newStartMinutes,
    newEndMinutes: newEndMinutes,
  );
}

CampusUpdateRowsCompanion campusUpdateToCompanion(
  domain.CampusUpdate value, {
  bool includeId = false,
}) {
  return CampusUpdateRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    classSlotId: Value(value.classSlotId),
    taskId: Value(value.taskId),
    date: Value(value.date),
    kind: Value(value.kind.name),
    note: Value(value.note),
    newStartMinutes: Value(value.newStartMinutes),
    newEndMinutes: Value(value.newEndMinutes),
  );
}

extension ExamRowMapper on ExamRow {
  domain.Exam toDomain() =>
      domain.Exam(
        id: id,
        courseId: courseId,
        taskId: taskId,
        dueAt: _utc(dueAt),
        room: room,
      );
}

ExamRowsCompanion examToCompanion(domain.Exam value, {bool includeId = false}) {
  return ExamRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    courseId: Value(value.courseId),
    taskId: Value(value.taskId),
    dueAt: Value(value.dueAt.toUtc()),
    room: Value(value.room),
  );
}

extension ExamTopicRowMapper on ExamTopicRow {
  domain.ExamTopic toDomain() =>
      domain.ExamTopic(id: id, examId: examId, title: title, done: done);
}

ExamTopicRowsCompanion examTopicToCompanion(
  domain.ExamTopic value, {
  bool includeId = false,
}) {
  return ExamTopicRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    examId: Value(value.examId),
    title: Value(value.title),
    done: Value(value.done),
  );
}

/// Settings live in shared_preferences, so there is no row mapper for them.
/// This keeps the import tidy for callers that map settings too.
typedef SettingsModel = domain.AppSettings;

extension CourseFolderRowMapper on CourseFolderRow {
  domain.CourseFolder toDomain() => domain.CourseFolder(
    id: id,
    courseId: courseId,
    parentId: parentId,
    name: name,
    createdAt: _utc(createdAt),
  );
}

CourseFolderRowsCompanion courseFolderToCompanion(
  domain.CourseFolder value, {
  bool includeId = false,
}) {
  return CourseFolderRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    courseId: Value(value.courseId),
    parentId: Value(value.parentId),
    name: Value(value.name),
    createdAt: Value(value.createdAt.toUtc()),
  );
}

extension CourseFileRowMapper on CourseFileRow {
  domain.CourseFile toDomain() => domain.CourseFile(
    id: id,
    courseId: courseId,
    folderId: folderId,
    name: name,
    storedPath: storedPath,
    sizeBytes: sizeBytes,
    mimeType: mimeType,
    createdAt: _utc(createdAt),
  );
}

CourseFileRowsCompanion courseFileToCompanion(
  domain.CourseFile value, {
  bool includeId = false,
}) {
  return CourseFileRowsCompanion(
    id: includeId ? Value(value.id) : const Value.absent(),
    courseId: Value(value.courseId),
    folderId: Value(value.folderId),
    name: Value(value.name),
    storedPath: Value(value.storedPath),
    sizeBytes: Value(value.sizeBytes),
    mimeType: Value(value.mimeType),
    createdAt: Value(value.createdAt.toUtc()),
  );
}

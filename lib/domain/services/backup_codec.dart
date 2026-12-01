import 'dart:convert';

import '../models/app_settings.dart';
import '../models/course.dart';
import '../models/course_file.dart';
import '../models/course_folder.dart';
import '../models/enums.dart';
import '../models/exam.dart';
import '../models/exam_topic.dart';
import '../models/semester.dart';
import '../models/task.dart';

/// Raised when a backup file cannot be decoded.
class BackupFormatException implements Exception {
  const BackupFormatException(this.message);

  final String message;

  @override
  String toString() => 'BackupFormatException: $message';
}

/// Everything needed to restore the app on another device.
class BackupData {
  const BackupData({
    required this.semesters,
    required this.courses,
    required this.tasks,
    required this.exams,
    required this.examTopics,
    required this.settings,
    this.folders = const [],
    this.files = const [],
    this.exportedAt,
  });

  final List<Semester> semesters;
  final List<Course> courses;
  final List<Task> tasks;
  final List<Exam> exams;
  final List<ExamTopic> examTopics;
  final AppSettings settings;

  /// Course document metadata. File bytes stay on the device.
  final List<CourseFolder> folders;
  final List<CourseFile> files;
  final DateTime? exportedAt;

  int get totalRecords =>
      semesters.length +
      courses.length +
      tasks.length +
      exams.length +
      examTopics.length +
      folders.length +
      files.length;
}

/// Current backup schema version.
const int backupVersion = 3;

String encodeBackup(BackupData data) => jsonEncode({
  'version': backupVersion,
  if (data.exportedAt != null)
    'exportedAt': data.exportedAt!.toUtc().toIso8601String(),
  'semesters': [for (final e in data.semesters) _semesterToJson(e)],
  'courses': [for (final e in data.courses) _courseToJson(e)],
  'tasks': [for (final e in data.tasks) _taskToJson(e)],
  'exams': [for (final e in data.exams) _examToJson(e)],
  'examTopics': [for (final e in data.examTopics) _examTopicToJson(e)],
  'folders': [for (final e in data.folders) _folderToJson(e)],
  'files': [for (final e in data.files) _fileToJson(e)],
  'settings': _settingsToJson(data.settings),
});

BackupData decodeBackup(String source) {
  final Object? decoded;
  try {
    decoded = jsonDecode(source);
  } on FormatException catch (e) {
    throw BackupFormatException('Not valid JSON: ${e.message}');
  }
  if (decoded is! Map<String, Object?>) {
    throw const BackupFormatException('Backup must be a JSON object.');
  }

  final version = decoded['version'];
  if (version is! num) {
    throw const BackupFormatException('Backup has no version.');
  }
  if (version.toInt() != backupVersion) {
    throw BackupFormatException(
      'Unsupported backup version ${version.toInt()}; expected $backupVersion.',
    );
  }

  try {
    return BackupData(
      exportedAt: decoded['exportedAt'] is String
          ? DateTime.tryParse(decoded['exportedAt'] as String)?.toUtc()
          : null,
      semesters: _list(decoded, 'semesters').map(_semesterFromJson).toList(),
      courses: _list(decoded, 'courses').map(_courseFromJson).toList(),
      tasks: _list(decoded, 'tasks').map(_taskFromJson).toList(),
      exams: _list(decoded, 'exams').map(_examFromJson).toList(),
      examTopics: _list(decoded, 'examTopics').map(_examTopicFromJson).toList(),
      folders: _list(decoded, 'folders').map(_folderFromJson).toList(),
      files: _list(decoded, 'files').map(_fileFromJson).toList(),
      settings: decoded['settings'] is Map<String, Object?>
          ? _settingsFromJson(decoded['settings'] as Map<String, Object?>)
          : const AppSettings(),
    );
  } on BackupFormatException {
    rethrow;
  } on Object catch (e) {
    throw BackupFormatException('Malformed backup: $e');
  }
}

List<Map<String, Object?>> _list(Map<String, Object?> json, String key) {
  final value = json[key];
  if (value == null) return const [];
  if (value is! List) {
    throw BackupFormatException('"$key" must be a list.');
  }
  return value.cast<Map<String, Object?>>();
}

String _str(Object? v) => v as String;
String? _strOrNull(Object? v) => v as String?;
int _int(Object? v) => (v as num).toInt();
double? _dblOrNull(Object? v) => (v as num?)?.toDouble();
bool _bool(Object? v) => v as bool;
DateTime _date(Object? v) => DateTime.parse(_str(v)).toUtc();
DateTime? _dateOrNull(Object? v) {
  final s = _strOrNull(v);
  return s == null ? null : DateTime.parse(s).toUtc();
}

String _dateStr(DateTime d) => d.toUtc().toIso8601String();

Map<String, Object?> _semesterToJson(Semester e) => {
  'id': e.id,
  'name': e.name,
  'startDate': _dateStr(e.startDate),
  'endDate': _dateStr(e.endDate),
  'isActive': e.isActive,
};

Semester _semesterFromJson(Map<String, Object?> j) => Semester(
  id: _int(j['id']),
  name: _str(j['name']),
  startDate: _date(j['startDate']),
  endDate: _date(j['endDate']),
  isActive: _bool(j['isActive']),
);

Map<String, Object?> _courseToJson(Course e) => {
  'id': e.id,
  'semesterId': e.semesterId,
  'name': e.name,
  'code': e.code,
  'creditHours': e.creditHours,
  'archived': e.archived,
};

Course _courseFromJson(Map<String, Object?> j) => Course(
  id: _int(j['id']),
  semesterId: _int(j['semesterId']),
  name: _str(j['name']),
  code: _str(j['code']),
  creditHours: (j['creditHours'] as num).toDouble(),
  archived: _bool(j['archived']),
);

Map<String, Object?> _taskToJson(Task e) => {
  'id': e.id,
  'courseId': e.courseId,
  'title': e.title,
  'type': e.type.name,
  'dueAt': _dateStr(e.dueAt),
  'priority': e.priority.name,
  'status': e.status.name,
  'notes': e.notes,
  'effortHours': e.effortHours,
  'reminderEnabled': e.reminderEnabled,
  'createdAt': _dateStr(e.createdAt),
  'updatedAt': _dateStr(e.updatedAt),
  'completedAt': e.completedAt == null ? null : _dateStr(e.completedAt!),
};

Task _taskFromJson(Map<String, Object?> j) => Task(
  id: _int(j['id']),
  courseId: _int(j['courseId']),
  title: _str(j['title']),
  type: TaskType.fromName(_str(j['type'])),
  dueAt: _date(j['dueAt']),
  priority: Priority.fromName(_str(j['priority'])),
  status: TaskStatus.fromName(_str(j['status'])),
  notes: _strOrNull(j['notes']),
  effortHours: _dblOrNull(j['effortHours']),
  reminderEnabled: _bool(j['reminderEnabled']),
  createdAt: _date(j['createdAt']),
  updatedAt: _date(j['updatedAt']),
  completedAt: _dateOrNull(j['completedAt']),
);

Map<String, Object?> _examToJson(Exam e) => {
  'id': e.id,
  'courseId': e.courseId,
  'taskId': e.taskId,
  'dueAt': _dateStr(e.dueAt),
  'room': e.room,
};

Exam _examFromJson(Map<String, Object?> j) => Exam(
  id: _int(j['id']),
  courseId: _int(j['courseId']),
  taskId: _int(j['taskId']),
  dueAt: _date(j['dueAt']),
  room: _strOrNull(j['room']),
);

Map<String, Object?> _examTopicToJson(ExamTopic e) => {
  'id': e.id,
  'examId': e.examId,
  'title': e.title,
  'done': e.done,
};

ExamTopic _examTopicFromJson(Map<String, Object?> j) => ExamTopic(
  id: _int(j['id']),
  examId: _int(j['examId']),
  title: _str(j['title']),
  done: _bool(j['done']),
);

Map<String, Object?> _settingsToJson(AppSettings s) => {
  'reminderTime': s.reminderTime,
  'dailySummaryEnabled': s.dailySummaryEnabled,
  'dailySummaryMinutes': s.dailySummaryMinutes,
  'workloadCount': s.workloadCount,
  'workloadWindowDays': s.workloadWindowDays,
  'onboardingDone': s.onboardingDone,
};

AppSettings _settingsFromJson(Map<String, Object?> j) => AppSettings(
  reminderTime: j['reminderTime'] == null ? 18 * 60 : _int(j['reminderTime']),
  dailySummaryEnabled: j['dailySummaryEnabled'] == null
      ? false
      : _bool(j['dailySummaryEnabled']),
  dailySummaryMinutes: j['dailySummaryMinutes'] == null
      ? 8 * 60
      : _int(j['dailySummaryMinutes']),
  workloadCount: j['workloadCount'] == null ? 3 : _int(j['workloadCount']),
  workloadWindowDays: j['workloadWindowDays'] == null
      ? 3
      : _int(j['workloadWindowDays']),
  onboardingDone: j['onboardingDone'] == null
      ? false
      : _bool(j['onboardingDone']),
);

Map<String, Object?> _folderToJson(CourseFolder e) => {
  'id': e.id,
  'courseId': e.courseId,
  'parentId': e.parentId,
  'name': e.name,
  'createdAt': _dateStr(e.createdAt),
};

CourseFolder _folderFromJson(Map<String, Object?> j) => CourseFolder(
  id: _int(j['id']),
  courseId: _int(j['courseId']),
  parentId: j['parentId'] == null ? null : _int(j['parentId']),
  name: _str(j['name']),
  createdAt: _date(j['createdAt']),
);

Map<String, Object?> _fileToJson(CourseFile e) => {
  'id': e.id,
  'courseId': e.courseId,
  'folderId': e.folderId,
  'name': e.name,
  'storedPath': e.storedPath,
  'sizeBytes': e.sizeBytes,
  'mimeType': e.mimeType,
  'createdAt': _dateStr(e.createdAt),
};

CourseFile _fileFromJson(Map<String, Object?> j) => CourseFile(
  id: _int(j['id']),
  courseId: _int(j['courseId']),
  folderId: j['folderId'] == null ? null : _int(j['folderId']),
  name: _str(j['name']),
  storedPath: _str(j['storedPath']),
  sizeBytes: _int(j['sizeBytes']),
  mimeType: _strOrNull(j['mimeType']),
  createdAt: _date(j['createdAt']),
);

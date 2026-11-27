import 'dart:convert';

import '../models/app_settings.dart';
import '../models/attendance_record.dart';
import '../models/campus_update.dart';
import '../models/class_slot.dart';
import '../models/course.dart';
import '../models/enums.dart';
import '../models/exam.dart';
import '../models/exam_topic.dart';
import '../models/grading_category.dart';
import '../models/grading_scale.dart';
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
    required this.categories,
    required this.tasks,
    required this.classSlots,
    required this.attendance,
    required this.campusUpdates,
    required this.exams,
    required this.examTopics,
    required this.settings,
    this.exportedAt,
  });

  final List<Semester> semesters;
  final List<Course> courses;
  final List<GradingCategory> categories;
  final List<Task> tasks;
  final List<ClassSlot> classSlots;
  final List<AttendanceRecord> attendance;
  final List<CampusUpdate> campusUpdates;
  final List<Exam> exams;
  final List<ExamTopic> examTopics;
  final AppSettings settings;
  final DateTime? exportedAt;

  int get totalRecords =>
      semesters.length +
      courses.length +
      categories.length +
      tasks.length +
      classSlots.length +
      attendance.length +
      campusUpdates.length +
      exams.length +
      examTopics.length;
}

/// Current backup schema version.
const int backupVersion = 1;

/// Encodes [data] as a versioned JSON document.
String encodeBackup(BackupData data) {
  return jsonEncode({
    'version': backupVersion,
    if (data.exportedAt != null)
      'exportedAt': data.exportedAt!.toUtc().toIso8601String(),
    'semesters': [for (final e in data.semesters) _semesterToJson(e)],
    'courses': [for (final e in data.courses) _courseToJson(e)],
    'categories': [for (final e in data.categories) _categoryToJson(e)],
    'tasks': [for (final e in data.tasks) _taskToJson(e)],
    'classSlots': [for (final e in data.classSlots) _slotToJson(e)],
    'attendance': [for (final e in data.attendance) _attendanceToJson(e)],
    'campusUpdates': [
      for (final e in data.campusUpdates) _campusUpdateToJson(e),
    ],
    'exams': [for (final e in data.exams) _examToJson(e)],
    'examTopics': [for (final e in data.examTopics) _examTopicToJson(e)],
    'settings': _settingsToJson(data.settings),
  });
}

/// Decodes a backup produced by [encodeBackup]. Throws
/// [BackupFormatException] on wrong versions or malformed content.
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
      categories: _list(decoded, 'categories').map(_categoryFromJson).toList(),
      tasks: _list(decoded, 'tasks').map(_taskFromJson).toList(),
      classSlots: _list(decoded, 'classSlots').map(_slotFromJson).toList(),
      attendance: _list(decoded, 'attendance').map(_attendanceFromJson).toList(),
      campusUpdates: _list(
        decoded,
        'campusUpdates',
      ).map(_campusUpdateFromJson).toList(),
      exams: _list(decoded, 'exams').map(_examFromJson).toList(),
      examTopics: _list(decoded, 'examTopics').map(_examTopicFromJson).toList(),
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
int? _intOrNull(Object? v) => (v as num?)?.toInt();
double _dbl(Object? v) => (v as num).toDouble();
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
  'attendanceThreshold': e.attendanceThreshold,
  'targetGrade': e.targetGrade,
  'archived': e.archived,
};

Course _courseFromJson(Map<String, Object?> j) => Course(
  id: _int(j['id']),
  semesterId: _int(j['semesterId']),
  name: _str(j['name']),
  code: _str(j['code']),
  creditHours: _dbl(j['creditHours']),
  attendanceThreshold: _dbl(j['attendanceThreshold']),
  targetGrade: _dblOrNull(j['targetGrade']),
  archived: _bool(j['archived']),
);

Map<String, Object?> _categoryToJson(GradingCategory e) => {
  'id': e.id,
  'courseId': e.courseId,
  'name': e.name,
  'weight': e.weight,
};

GradingCategory _categoryFromJson(Map<String, Object?> j) => GradingCategory(
  id: _int(j['id']),
  courseId: _int(j['courseId']),
  name: _str(j['name']),
  weight: _dbl(j['weight']),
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
  'categoryId': e.categoryId,
  'score': e.score,
  'maxScore': e.maxScore,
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
  categoryId: _intOrNull(j['categoryId']),
  score: _dblOrNull(j['score']),
  maxScore: _dblOrNull(j['maxScore']),
  reminderEnabled: _bool(j['reminderEnabled']),
  createdAt: _date(j['createdAt']),
  updatedAt: _date(j['updatedAt']),
  completedAt: _dateOrNull(j['completedAt']),
);

Map<String, Object?> _slotToJson(ClassSlot e) => {
  'id': e.id,
  'courseId': e.courseId,
  'weekday': e.weekday,
  'startMinutes': e.startMinutes,
  'endMinutes': e.endMinutes,
  'room': e.room,
  'type': e.type.name,
};

ClassSlot _slotFromJson(Map<String, Object?> j) => ClassSlot(
  id: _int(j['id']),
  courseId: _int(j['courseId']),
  weekday: _int(j['weekday']),
  startMinutes: _int(j['startMinutes']),
  endMinutes: _int(j['endMinutes']),
  room: _strOrNull(j['room']),
  type: ClassType.fromName(_str(j['type'])),
);

Map<String, Object?> _attendanceToJson(AttendanceRecord e) => {
  'id': e.id,
  'classSlotId': e.classSlotId,
  'date': e.date,
  'status': e.status.name,
};

AttendanceRecord _attendanceFromJson(Map<String, Object?> j) =>
    AttendanceRecord(
      id: _int(j['id']),
      classSlotId: _int(j['classSlotId']),
      date: _str(j['date']),
      status: AttendanceStatus.fromName(_str(j['status'])),
    );

Map<String, Object?> _campusUpdateToJson(CampusUpdate e) => {
  'id': e.id,
  'classSlotId': e.classSlotId,
  'taskId': e.taskId,
  'date': e.date,
  'kind': e.kind.name,
  'note': e.note,
  'newStartMinutes': e.newStartMinutes,
  'newEndMinutes': e.newEndMinutes,
};

CampusUpdate _campusUpdateFromJson(Map<String, Object?> j) => CampusUpdate(
  id: _int(j['id']),
  classSlotId: _intOrNull(j['classSlotId']),
  taskId: _intOrNull(j['taskId']),
  date: _str(j['date']),
  kind: CampusUpdateKind.fromName(_str(j['kind'])),
  note: _strOrNull(j['note']),
  newStartMinutes: _intOrNull(j['newStartMinutes']),
  newEndMinutes: _intOrNull(j['newEndMinutes']),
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
  'excusedCountsAsHeld': s.excusedCountsAsHeld,
  'onboardingDone': s.onboardingDone,
  'gradingScale': s.gradingScale?.toJson(),
};

AppSettings _settingsFromJson(Map<String, Object?> j) {
  final scale = j['gradingScale'];
  return AppSettings(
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
    excusedCountsAsHeld: j['excusedCountsAsHeld'] == null
        ? false
        : _bool(j['excusedCountsAsHeld']),
    onboardingDone: j['onboardingDone'] == null
        ? false
        : _bool(j['onboardingDone']),
    gradingScale: scale is Map<String, Object?>
        ? GradingScale.fromJson(scale)
        : null,
  );
}

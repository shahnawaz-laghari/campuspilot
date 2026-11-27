import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/models/attendance_record.dart';
import 'package:campuspilot_app/domain/models/campus_update.dart';
import 'package:campuspilot_app/domain/models/class_slot.dart';
import 'package:campuspilot_app/domain/models/course.dart';
import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/models/exam.dart';
import 'package:campuspilot_app/domain/models/exam_topic.dart';
import 'package:campuspilot_app/domain/models/grading_category.dart';
import 'package:campuspilot_app/domain/models/semester.dart';
import 'package:campuspilot_app/domain/models/task.dart';

/// Fixed "now" used across tests: 2025-03-10 12:00 UTC.
final DateTime testNow = DateTime.utc(2025, 3, 10, 12);

/// UTC+5 conversion used by tests that exercise local-date logic.
DateTime toLocalPlus5(DateTime utc) => utc.add(const Duration(hours: 5));
DateTime toUtcPlus5(DateTime localWall) =>
    localWall.subtract(const Duration(hours: 5));

Task buildTask({
  int id = 1,
  int courseId = 1,
  String title = 'Task',
  TaskType type = TaskType.assignment,
  DateTime? dueAt,
  Priority priority = Priority.medium,
  TaskStatus status = TaskStatus.notStarted,
  String? notes,
  double? effortHours,
  int? categoryId,
  double? score,
  double? maxScore,
  bool reminderEnabled = true,
}) {
  final created = DateTime.utc(2025, 1, 1);
  return Task(
    id: id,
    courseId: courseId,
    title: title,
    type: type,
    dueAt: dueAt ?? DateTime.utc(2025, 3, 11, 12),
    priority: priority,
    status: status,
    notes: notes,
    effortHours: effortHours,
    categoryId: categoryId,
    score: score,
    maxScore: maxScore,
    reminderEnabled: reminderEnabled,
    createdAt: created,
    updatedAt: created,
    completedAt: status == TaskStatus.completed
        ? DateTime.utc(2025, 3, 9)
        : null,
  );
}

GradingCategory buildCategory({
  int id = 1,
  int courseId = 1,
  String name = 'Category',
  double weight = 100,
}) {
  return GradingCategory(
    id: id,
    courseId: courseId,
    name: name,
    weight: weight,
  );
}

AttendanceRecord buildRecord({
  int id = 1,
  int classSlotId = 1,
  String date = '2025-03-10',
  AttendanceStatus status = AttendanceStatus.attended,
}) {
  return AttendanceRecord(
    id: id,
    classSlotId: classSlotId,
    date: date,
    status: status,
  );
}

/// [attended] attended records followed by [absent] absent records.
List<AttendanceRecord> buildAttendance(int attended, int absent) {
  var id = 1;
  return [
    for (var i = 0; i < attended; i++)
      buildRecord(id: id++, status: AttendanceStatus.attended),
    for (var i = 0; i < absent; i++)
      buildRecord(id: id++, status: AttendanceStatus.absent),
  ];
}

Course buildCourse({
  int id = 1,
  int semesterId = 1,
  String name = 'Algorithms',
  String code = 'CS301',
  double creditHours = 3,
  double attendanceThreshold = 0.75,
  double? targetGrade,
  bool archived = false,
}) {
  return Course(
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

Semester buildSemester({
  int id = 1,
  String name = 'My Semester',
  DateTime? startDate,
  DateTime? endDate,
  bool isActive = true,
}) {
  return Semester(
    id: id,
    name: name,
    startDate: startDate ?? DateTime.utc(2025, 3, 1),
    endDate: endDate ?? DateTime.utc(2025, 6, 30),
    isActive: isActive,
  );
}

ClassSlot buildSlot({
  int id = 1,
  int courseId = 1,
  int weekday = DateTime.monday,
  int startMinutes = 9 * 60,
  int endMinutes = 10 * 60,
  String? room,
  ClassType type = ClassType.lecture,
}) {
  return ClassSlot(
    id: id,
    courseId: courseId,
    weekday: weekday,
    startMinutes: startMinutes,
    endMinutes: endMinutes,
    room: room,
    type: type,
  );
}

CampusUpdate buildCampusUpdate({
  int id = 1,
  int? classSlotId = 1,
  int? taskId,
  String date = '2025-03-10',
  CampusUpdateKind kind = CampusUpdateKind.cancelled,
  String? note,
}) {
  return CampusUpdate(
    id: id,
    classSlotId: classSlotId,
    taskId: taskId,
    date: date,
    kind: kind,
    note: note,
  );
}

Exam buildExam({
  int id = 1,
  int courseId = 1,
  int taskId = 1,
  DateTime? dueAt,
  String? room,
}) {
  return Exam(
    id: id,
    courseId: courseId,
    taskId: taskId,
    dueAt: dueAt ?? DateTime.utc(2025, 4, 1, 9),
    room: room,
  );
}

ExamTopic buildTopic({
  int id = 1,
  int examId = 1,
  String title = 'Topic',
  bool done = false,
}) {
  return ExamTopic(id: id, examId: examId, title: title, done: done);
}

const AppSettings defaultSettings = AppSettings();

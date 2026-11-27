import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/models/course.dart';
import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/models/exam.dart';
import 'package:campuspilot_app/domain/models/exam_topic.dart';
import 'package:campuspilot_app/domain/models/semester.dart';
import 'package:campuspilot_app/domain/models/task.dart';

final DateTime testNow = DateTime.utc(2025, 3, 10, 12);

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
    reminderEnabled: reminderEnabled,
    createdAt: created,
    updatedAt: created,
    completedAt: status == TaskStatus.completed
        ? DateTime.utc(2025, 3, 9)
        : null,
  );
}

Course buildCourse({
  int id = 1,
  int semesterId = 1,
  String name = 'Algorithms',
  String code = 'CS301',
  double creditHours = 3,
  bool archived = false,
}) {
  return Course(
    id: id,
    semesterId: semesterId,
    name: name,
    code: code,
    creditHours: creditHours,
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

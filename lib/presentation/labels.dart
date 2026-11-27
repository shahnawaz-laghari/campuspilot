import 'package:flutter/material.dart';

import '../domain/models/enums.dart';
import 'strings.dart';

/// Display mapping for enums. No business rules live here.
abstract final class Labels {
  static String taskType(TaskType type) => switch (type) {
    TaskType.assignment => S.typeAssignment,
    TaskType.quiz => S.typeQuiz,
    TaskType.lab => S.typeLab,
    TaskType.presentation => S.typePresentation,
    TaskType.project => S.typeProject,
    TaskType.exam => S.typeExam,
    TaskType.reading => S.typeReading,
    TaskType.other => S.typeOther,
  };

  static String taskStatus(TaskStatus status) => switch (status) {
    TaskStatus.notStarted => S.statusNotStarted,
    TaskStatus.inProgress => S.statusInProgress,
    TaskStatus.completed => S.statusCompleted,
  };

  static String priority(Priority priority) => switch (priority) {
    Priority.low => S.priorityLow,
    Priority.medium => S.priorityMedium,
    Priority.high => S.priorityHigh,
  };

  static String attendanceLabel(AttendanceLabel label) => switch (label) {
    AttendanceLabel.safe => S.safe,
    AttendanceLabel.warning => S.warning,
    AttendanceLabel.shortage => S.shortage,
    AttendanceLabel.noData => S.noData,
  };

  static String attendanceStatus(AttendanceStatus status) => switch (status) {
    AttendanceStatus.attended => S.attended,
    AttendanceStatus.absent => S.absent,
    AttendanceStatus.cancelled => S.cancelled,
    AttendanceStatus.excused => S.excused,
  };

  static String classType(ClassType type) => switch (type) {
    ClassType.lecture => S.lecture,
    ClassType.lab => S.lab,
    ClassType.tutorial => S.tutorial,
  };

  static String weekday(int weekday) => switch (weekday) {
    DateTime.monday => S.monday,
    DateTime.tuesday => S.tuesday,
    DateTime.wednesday => S.wednesday,
    DateTime.thursday => S.thursday,
    DateTime.friday => S.friday,
    DateTime.saturday => S.saturday,
    _ => S.sunday,
  };

  static String campusUpdateKind(CampusUpdateKind kind) => switch (kind) {
    CampusUpdateKind.cancelled => S.updateCancelled,
    CampusUpdateKind.roomChanged => S.updateRoomChanged,
    CampusUpdateKind.rescheduled => S.updateRescheduled,
    CampusUpdateKind.quizAnnounced => S.updateQuizAnnounced,
    CampusUpdateKind.deadlineExtended => S.updateDeadlineExtended,
  };

  static IconData taskTypeIcon(TaskType type) => switch (type) {
    TaskType.assignment => Icons.assignment_outlined,
    TaskType.quiz => Icons.quiz_outlined,
    TaskType.lab => Icons.science_outlined,
    TaskType.presentation => Icons.co_present_outlined,
    TaskType.project => Icons.workspaces_outline,
    TaskType.exam => Icons.school_outlined,
    TaskType.reading => Icons.menu_book_outlined,
    TaskType.other => Icons.push_pin_outlined,
  };

  static String formatMinutes(int minutes) {
    final h = (minutes ~/ 60) % 24;
    final m = minutes % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
  }

  static String formatPercent(double? value) {
    if (value == null) return '—';
    return '${value.toStringAsFixed(1)}%';
  }
}

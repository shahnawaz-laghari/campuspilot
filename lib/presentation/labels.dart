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
}

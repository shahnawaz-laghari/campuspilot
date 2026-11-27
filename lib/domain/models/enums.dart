/// Core enumerations shared across the domain layer.
///
/// Values are persisted by [name], so never rename an existing value without a
/// database migration.
library;

enum TaskType {
  assignment,
  quiz,
  lab,
  presentation,
  project,
  exam,
  reading,
  other;

  /// Types that count towards grade calculation and the workload warning.
  bool get isGraded => switch (this) {
    TaskType.assignment ||
    TaskType.quiz ||
    TaskType.lab ||
    TaskType.presentation ||
    TaskType.project ||
    TaskType.exam => true,
    TaskType.reading || TaskType.other => false,
  };

  /// Quizzes and exams get an extra two-days-before reminder.
  bool get hasEarlyReminder =>
      this == TaskType.quiz || this == TaskType.exam;

  static TaskType fromName(String name) => TaskType.values.firstWhere(
    (v) => v.name == name,
    orElse: () => TaskType.other,
  );
}

enum TaskStatus {
  notStarted,
  inProgress,
  completed;

  static TaskStatus fromName(String name) => TaskStatus.values.firstWhere(
    (v) => v.name == name,
    orElse: () => TaskStatus.notStarted,
  );
}

enum Priority {
  low,
  medium,
  high;

  static Priority fromName(String name) => Priority.values.firstWhere(
    (v) => v.name == name,
    orElse: () => Priority.medium,
  );
}

enum AttendanceStatus {
  attended,
  absent,
  cancelled,
  excused;

  static AttendanceStatus fromName(String name) =>
      AttendanceStatus.values.firstWhere(
        (v) => v.name == name,
        orElse: () => AttendanceStatus.attended,
      );
}

/// Human-facing attendance label. Always rendered as text, never colour alone.
enum AttendanceLabel {
  safe,
  warning,
  shortage,
  noData;

  static AttendanceLabel fromName(String name) =>
      AttendanceLabel.values.firstWhere(
        (v) => v.name == name,
        orElse: () => AttendanceLabel.noData,
      );
}

enum ClassType {
  lecture,
  lab,
  tutorial;

  static ClassType fromName(String name) => ClassType.values.firstWhere(
    (v) => v.name == name,
    orElse: () => ClassType.lecture,
  );
}

enum CampusUpdateKind {
  cancelled,
  roomChanged,
  rescheduled,
  quizAnnounced,
  deadlineExtended;

  static CampusUpdateKind fromName(String name) =>
      CampusUpdateKind.values.firstWhere(
        (v) => v.name == name,
        orElse: () => CampusUpdateKind.cancelled,
      );
}

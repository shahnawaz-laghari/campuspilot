/// A value the user supplied that may be invalid.
class ValidationResult {
  const ValidationResult(this.errors);

  const ValidationResult.valid() : errors = const {};

  /// Field name to human-readable message. Empty when valid.
  final Map<String, String> errors;

  bool get isValid => errors.isEmpty;

  bool hasError(String field) => errors.containsKey(field);

  String? messageFor(String field) => errors[field];
}

/// Field keys used by [ValidationResult].
abstract final class TaskFields {
  static const title = 'title';
  static const course = 'course';
  static const dueAt = 'dueAt';
  static const score = 'score';
}

/// Field keys for course validation.
abstract final class CourseFields {
  static const name = 'name';
  static const code = 'code';
  static const credits = 'credits';
  static const threshold = 'threshold';
  static const targetGrade = 'targetGrade';
}

/// Minimal task input needed to validate a new or edited task.
class TaskDraft {
  const TaskDraft({this.title = '', this.courseId, this.dueAt});

  final String title;
  final int? courseId;
  final DateTime? dueAt;
}

/// A task needs a non-blank title, a course and a due date.
ValidationResult validateTask(TaskDraft draft) {
  final errors = <String, String>{};

  if (draft.title.trim().isEmpty) {
    errors[TaskFields.title] = 'Enter a title.';
  }
  if (draft.courseId == null || draft.courseId! <= 0) {
    errors[TaskFields.course] = 'Choose a course.';
  }
  if (draft.dueAt == null) {
    errors[TaskFields.dueAt] = 'Choose a due date and time.';
  }

  return ValidationResult(errors);
}

/// Minimal course input needed to validate a new or edited course.
class CourseDraft {
  const CourseDraft({
    this.name = '',
    this.code = '',
    this.creditHours,
    this.attendanceThreshold,
    this.targetGrade,
  });

  final String name;
  final String code;
  final double? creditHours;

  /// Fraction (0, 1].
  final double? attendanceThreshold;

  /// Fraction [0, 1], optional.
  final double? targetGrade;
}

/// A course needs a name, a code, credits above zero and a threshold in (0, 1].
ValidationResult validateCourse(CourseDraft draft) {
  final errors = <String, String>{};

  if (draft.name.trim().isEmpty) {
    errors[CourseFields.name] = 'Enter a course name.';
  }
  if (draft.code.trim().isEmpty) {
    errors[CourseFields.code] = 'Enter a course code.';
  }
  final credits = draft.creditHours;
  if (credits == null || credits <= 0) {
    errors[CourseFields.credits] = 'Credit hours must be greater than 0.';
  }
  final threshold = draft.attendanceThreshold;
  if (threshold == null || threshold <= 0 || threshold > 1) {
    errors[CourseFields.threshold] =
        'Attendance threshold must be between 1% and 100%.';
  }
  final target = draft.targetGrade;
  if (target != null && (target < 0 || target > 1)) {
    errors[CourseFields.targetGrade] =
        'Target grade must be between 0% and 100%.';
  }

  return ValidationResult(errors);
}

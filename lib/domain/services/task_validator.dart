/// Field-keyed validation messages returned to the UI.
class ValidationResult {
  const ValidationResult([this.errors = const <String, String>{}]);

  const ValidationResult.valid() : errors = const <String, String>{};

  final Map<String, String> errors;

  bool get isValid => errors.isEmpty;

  String? messageFor(String field) => errors[field];
}

abstract final class TaskFields {
  static const title = 'title';
  static const course = 'course';
  static const dueAt = 'dueAt';
}

abstract final class CourseFields {
  static const name = 'name';
  static const code = 'code';
  static const credits = 'credits';
}

class TaskDraft {
  const TaskDraft({this.title = '', this.courseId, this.dueAt});

  final String title;
  final int? courseId;
  final DateTime? dueAt;
}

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

class CourseDraft {
  const CourseDraft({this.name = '', this.code = '', this.creditHours});

  final String name;
  final String code;
  final double? creditHours;
}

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
  return ValidationResult(errors);
}

import 'package:campuspilot_app/domain/services/task_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('validateTask', () {
    final valid = TaskDraft(
      title: 'Lab report',
      courseId: 1,
      dueAt: DateTime.utc(2025, 3, 10),
    );

    test('a complete draft is valid', () {
      expect(validateTask(valid).isValid, isTrue);
    });

    test('empty or whitespace title is rejected and names the field', () {
      for (final title in ['', '   ']) {
        final result = validateTask(
          TaskDraft(title: title, courseId: 1, dueAt: valid.dueAt),
        );
        expect(result.isValid, isFalse);
        expect(result.hasError(TaskFields.title), isTrue);
      }
    });

    test('missing course is rejected and names the field', () {
      final result = validateTask(
        TaskDraft(title: 'x', dueAt: DateTime.utc(2025, 3, 10)),
      );
      expect(result.hasError(TaskFields.course), isTrue);
    });

    test('missing due date is rejected and names the field', () {
      final result = validateTask(const TaskDraft(title: 'x', courseId: 1));
      expect(result.hasError(TaskFields.dueAt), isTrue);
    });
  });

  group('validateCourse', () {
    final valid = CourseDraft(
      name: 'Algorithms',
      code: 'CS301',
      creditHours: 3,
      attendanceThreshold: 0.75,
    );

    test('a complete draft is valid', () {
      expect(validateCourse(valid).isValid, isTrue);
    });

    test('a threshold of exactly 1.0 is accepted', () {
      expect(
        validateCourse(
          CourseDraft(
            name: 'Algorithms',
            code: 'CS301',
            creditHours: 3,
            attendanceThreshold: 1.0,
          ),
        ).isValid,
        isTrue,
      );
    });

    test('credits at or below zero are rejected', () {
      for (final credits in [0.0, -1.0]) {
        final result = validateCourse(
          CourseDraft(
            name: 'A',
            code: 'B',
            creditHours: credits,
            attendanceThreshold: 0.75,
          ),
        );
        expect(result.hasError(CourseFields.credits), isTrue);
      }
    });

    test('a threshold outside (0, 1] is rejected', () {
      for (final threshold in [0.0, -0.1, 1.01]) {
        final result = validateCourse(
          CourseDraft(
            name: 'A',
            code: 'B',
            creditHours: 3,
            attendanceThreshold: threshold,
          ),
        );
        expect(result.hasError(CourseFields.threshold), isTrue);
      }
    });

    test('an out-of-range target grade is rejected', () {
      final result = validateCourse(
        CourseDraft(
          name: 'A',
          code: 'B',
          creditHours: 3,
          attendanceThreshold: 0.75,
          targetGrade: 1.5,
        ),
      );
      expect(result.hasError(CourseFields.targetGrade), isTrue);
    });
  });
}

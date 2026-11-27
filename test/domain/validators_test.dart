import 'package:campuspilot_app/domain/services/task_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('validateTask', () {
    test('a complete draft is valid', () {
      final result = validateTask(
        TaskDraft(
          title: 'Assignment 1',
          courseId: 1,
          dueAt: DateTime.utc(2025, 3, 11),
        ),
      );
      expect(result.isValid, isTrue);
    });

    test('empty or whitespace title is rejected and names the field', () {
      final result = validateTask(TaskDraft(title: '   ', courseId: 1, dueAt: DateTime.utc(2025, 3, 11)));
      expect(result.isValid, isFalse);
      expect(result.messageFor(TaskFields.title), isNotNull);
    });

    test('missing course is rejected and names the field', () {
      final result = validateTask(
        TaskDraft(title: 'A', dueAt: DateTime.utc(2025, 3, 11)),
      );
      expect(result.messageFor(TaskFields.course), isNotNull);
    });

    test('missing due date is rejected and names the field', () {
      final result = validateTask(TaskDraft(title: 'A', courseId: 1));
      expect(result.messageFor(TaskFields.dueAt), isNotNull);
    });
  });

  group('validateCourse', () {
    test('a complete draft is valid', () {
      final result = validateCourse(
        CourseDraft(name: 'Algorithms', code: 'CS301', creditHours: 3),
      );
      expect(result.isValid, isTrue);
    });

    test('credits at or below zero are rejected', () {
      final result = validateCourse(
        CourseDraft(name: 'A', code: 'C', creditHours: 0),
      );
      expect(result.messageFor(CourseFields.credits), isNotNull);
    });

    test('missing name and code are rejected', () {
      final result = validateCourse(const CourseDraft());
      expect(result.messageFor(CourseFields.name), isNotNull);
      expect(result.messageFor(CourseFields.code), isNotNull);
    });
  });
}

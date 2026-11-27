import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/services/workload_checker.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  group('workloadWarning', () {
    test('3 graded items on the 10th, 11th and 12th warn', () {
      final tasks = [
        buildTask(id: 1, dueAt: DateTime.utc(2025, 3, 10, 9)),
        buildTask(id: 2, dueAt: DateTime.utc(2025, 3, 11, 9)),
        buildTask(id: 3, dueAt: DateTime.utc(2025, 3, 12, 9)),
      ];
      final warning = workloadWarning(tasks, 3, 3, toLocalPlus5);
      expect(warning, isNotNull);
      expect(warning!.map((t) => t.id), [1, 2, 3]);
    });

    test('10th, 11th, 13th spans 3 days so no warning with window 3', () {
      final tasks = [
        buildTask(id: 1, dueAt: DateTime.utc(2025, 3, 10, 9)),
        buildTask(id: 2, dueAt: DateTime.utc(2025, 3, 11, 9)),
        buildTask(id: 3, dueAt: DateTime.utc(2025, 3, 13, 9)),
      ];
      expect(workloadWarning(tasks, 3, 3, toLocalPlus5), isNull);
      expect(workloadWarning(tasks, 3, 4, toLocalPlus5), isNotNull);
    });

    test('completed items and non-graded tasks are excluded', () {
      final tasks = [
        buildTask(id: 1, dueAt: DateTime.utc(2025, 3, 10, 9)),
        buildTask(
          id: 2,
          dueAt: DateTime.utc(2025, 3, 11, 9),
          status: TaskStatus.completed,
        ),
        buildTask(
          id: 3,
          dueAt: DateTime.utc(2025, 3, 11, 9),
          type: TaskType.reading,
        ),
        buildTask(
          id: 4,
          dueAt: DateTime.utc(2025, 3, 12, 9),
          type: TaskType.other,
        ),
      ];
      expect(workloadWarning(tasks, 3, 3, toLocalPlus5), isNull);
    });

    test('count and window come from the caller', () {
      final tasks = [
        buildTask(id: 1, dueAt: DateTime.utc(2025, 3, 10, 9)),
        buildTask(id: 2, dueAt: DateTime.utc(2025, 3, 11, 9)),
      ];
      expect(workloadWarning(tasks, 3, 3, toLocalPlus5), isNull);
      expect(workloadWarning(tasks, 2, 3, toLocalPlus5), isNotNull);
    });
  });
}

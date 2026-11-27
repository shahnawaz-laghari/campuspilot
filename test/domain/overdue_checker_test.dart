import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/services/overdue_checker.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  group('isOverdue', () {
    final due = DateTime.utc(2025, 3, 10, 18);

    test('due 18:00, now 17:59, not completed -> not overdue', () {
      final task = buildTask(dueAt: due);
      expect(isOverdue(task, DateTime.utc(2025, 3, 10, 17, 59)), isFalse);
    });

    test('due 18:00, now 18:01, not completed -> overdue', () {
      final task = buildTask(dueAt: due);
      expect(isOverdue(task, DateTime.utc(2025, 3, 10, 18, 1)), isTrue);
    });

    test('due yesterday, completed -> not overdue', () {
      final task = buildTask(
        dueAt: DateTime.utc(2025, 3, 9, 18),
        status: TaskStatus.completed,
      );
      expect(isOverdue(task, testNow), isFalse);
    });

    test('due exactly at now -> not overdue', () {
      final task = buildTask(dueAt: testNow);
      expect(isOverdue(task, testNow), isFalse);
    });
  });
}

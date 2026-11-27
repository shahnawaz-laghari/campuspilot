import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/services/reminder_planner.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  group('planReminders', () {
    // Due 2025-03-10 15:00 local at UTC+5 == 2025-03-10 10:00 UTC.
    final dueUtc = DateTime.utc(2025, 3, 10, 10);

    test('day-before fires the day before at 18:00 local', () {
      final task = buildTask(id: 7, dueAt: dueUtc);
      final plans = planReminders(
        task,
        defaultSettings,
        DateTime.utc(2025, 3, 1),
        toLocal: toLocalPlus5,
        toUtc: toUtcPlus5,
      );

      expect(plans, hasLength(1));
      expect(plans.single.fireAtUtc, DateTime.utc(2025, 3, 9, 13));
      expect(plans.single.notificationId, 70);
    });

    test('quizzes and exams also get a two-days-before plan', () {
      for (final type in [TaskType.quiz, TaskType.exam]) {
        final task = buildTask(id: 7, dueAt: dueUtc, type: type);
        final plans = planReminders(
          task,
          defaultSettings,
          DateTime.utc(2025, 3, 1),
          toLocal: toLocalPlus5,
          toUtc: toUtcPlus5,
        );
        expect(plans, hasLength(2), reason: '$type');
        expect(
          plans.map((p) => p.notificationId),
          containsAll(<int>[70, 71]),
        );
        final early = plans.firstWhere((p) => p.notificationId == 71);
        expect(early.fireAtUtc, DateTime.utc(2025, 3, 8, 13));
      }
    });

    test('plans in the past are dropped', () {
      final task = buildTask(id: 7, dueAt: dueUtc);
      final plans = planReminders(
        task,
        defaultSettings,
        DateTime.utc(2025, 3, 9, 14), // after 13:00 UTC on the 9th
        toLocal: toLocalPlus5,
        toUtc: toUtcPlus5,
      );
      expect(plans, isEmpty);
    });

    test('reminders off returns an empty list', () {
      final task = buildTask(dueAt: dueUtc, reminderEnabled: false);
      expect(
        planReminders(
          task,
          defaultSettings,
          DateTime.utc(2025, 3, 1),
          toLocal: toLocalPlus5,
          toUtc: toUtcPlus5,
        ),
        isEmpty,
      );
    });

    test('completed tasks return an empty list', () {
      final task = buildTask(dueAt: dueUtc, status: TaskStatus.completed);
      expect(
        planReminders(
          task,
          defaultSettings,
          DateTime.utc(2025, 3, 1),
          toLocal: toLocalPlus5,
          toUtc: toUtcPlus5,
        ),
        isEmpty,
      );
    });

    test('respects a custom reminder time', () {
      final task = buildTask(id: 3, dueAt: dueUtc);
      final settings = defaultSettings.copyWith(reminderTime: 8 * 60);
      final plans = planReminders(
        task,
        settings,
        DateTime.utc(2025, 3, 1),
        toLocal: toLocalPlus5,
        toUtc: toUtcPlus5,
      );
      // 08:00 local on 2025-03-09 == 03:00 UTC.
      expect(plans.single.fireAtUtc, DateTime.utc(2025, 3, 9, 3));
      expect(plans.single.notificationId, 30);
    });
  });
}

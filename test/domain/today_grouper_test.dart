import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/services/today_grouper.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  // testNow is 2025-03-10 12:00 UTC, which is 2025-03-10 17:00 at UTC+5.
  group('groupForToday', () {
    test('a task due earlier today goes to overdue, not dueToday', () {
      final task = buildTask(dueAt: DateTime.utc(2025, 3, 10, 11));
      final groups = groupForToday(
        [task],
        testNow,
        toLocal: toLocalPlus5,
      );
      expect(groups.overdue, [task]);
      expect(groups.dueToday, isEmpty);
    });

    test('a task due later today goes to dueToday', () {
      final task = buildTask(dueAt: DateTime.utc(2025, 3, 10, 15));
      final groups = groupForToday(
        [task],
        testNow,
        toLocal: toLocalPlus5,
      );
      expect(groups.dueToday, [task]);
      expect(groups.overdue, isEmpty);
    });

    test('tomorrow and seven days go to next7Days; eight days to none', () {
      final tomorrow = buildTask(id: 1, dueAt: DateTime.utc(2025, 3, 11, 12));
      final in7 = buildTask(id: 2, dueAt: DateTime.utc(2025, 3, 17, 12));
      final in8 = buildTask(id: 3, dueAt: DateTime.utc(2025, 3, 18, 12));

      final groups = groupForToday(
        [tomorrow, in7, in8],
        testNow,
        toLocal: toLocalPlus5,
      );
      expect(groups.next7Days, [tomorrow, in7]);
      expect(groups.next7Days.contains(in8), isFalse);
    });

    test('completed tasks appear in no group', () {
      final task = buildTask(
        dueAt: DateTime.utc(2025, 3, 10, 15),
        status: TaskStatus.completed,
      );
      final groups = groupForToday(
        [task],
        testNow,
        toLocal: toLocalPlus5,
      );
      expect(groups.isEmpty, isTrue);
    });

    test('groups are sorted by due instant ascending', () {
      final later = buildTask(id: 1, dueAt: DateTime.utc(2025, 3, 10, 16));
      final earlier = buildTask(id: 2, dueAt: DateTime.utc(2025, 3, 10, 14));
      final groups = groupForToday(
        [later, earlier],
        testNow,
        toLocal: toLocalPlus5,
      );
      expect(groups.dueToday.map((t) => t.id), [2, 1]);
    });

    test('local date boundaries: 20:00 UTC is next local day at UTC+5', () {
      // 2025-03-10 20:00 UTC is 2025-03-11 01:00 local, i.e. tomorrow.
      final task = buildTask(dueAt: DateTime.utc(2025, 3, 10, 20));
      final groups = groupForToday(
        [task],
        testNow,
        toLocal: toLocalPlus5,
      );
      expect(groups.next7Days, [task]);
      expect(groups.dueToday, isEmpty);
      expect(groups.overdue, isEmpty);
    });
  });
}

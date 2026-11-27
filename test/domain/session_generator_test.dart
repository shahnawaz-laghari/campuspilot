import 'package:campuspilot_app/domain/services/session_generator.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  group('generateSessions', () {
    test('a Monday slot from a Wednesday start begins the next Monday', () {
      // 2025-03-05 is a Wednesday.
      final slot = buildSlot(weekday: DateTime.monday);
      final sessions = generateSessions(
        slot,
        DateTime.utc(2025, 3, 5),
        DateTime.utc(2025, 3, 31),
      );
      expect(sessions.first.date, DateTime.utc(2025, 3, 10));
      expect(sessions.first.date.weekday, DateTime.monday);
    });

    test('sessions are generated only up to the until date', () {
      final slot = buildSlot(weekday: DateTime.monday);
      final sessions = generateSessions(
        slot,
        DateTime.utc(2025, 3, 3),
        DateTime.utc(2025, 3, 24),
      );
      expect(sessions.map((s) => s.date), [
        DateTime.utc(2025, 3, 3),
        DateTime.utc(2025, 3, 10),
        DateTime.utc(2025, 3, 17),
        DateTime.utc(2025, 3, 24),
      ]);
    });

    test('an until date before the semester start yields nothing', () {
      final slot = buildSlot(weekday: DateTime.monday);
      expect(
        generateSessions(
          slot,
          DateTime.utc(2025, 3, 5),
          DateTime.utc(2025, 3, 1),
        ),
        isEmpty,
      );
    });

    test('a slot that starts on the semester start day is included', () {
      final slot = buildSlot(weekday: DateTime.wednesday);
      final sessions = generateSessions(
        slot,
        DateTime.utc(2025, 3, 5),
        DateTime.utc(2025, 3, 5),
      );
      expect(sessions.single.date, DateTime.utc(2025, 3, 5));
    });
  });
}

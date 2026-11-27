import 'package:campuspilot_app/domain/models/enums.dart';
import 'package:campuspilot_app/domain/services/attendance_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  group('summariseAttendance', () {
    void check({
      required int attended,
      required int absent,
      required double threshold,
      required double? percentage,
      required int allowed,
      required AttendanceLabel label,
    }) {
      final summary = summariseAttendance(
        buildAttendance(attended, absent),
        threshold: threshold,
        excusedCountsAsHeld: false,
      );
      expect(summary.attended, attended);
      expect(summary.held, attended + absent);
      expect(summary.allowedAbsences, allowed);
      expect(summary.label, label);
      if (percentage == null) {
        expect(summary.percentage, isNull);
      } else {
        expect(summary.percentage, closeTo(percentage, 1e-9));
      }
    }

    test('18 attended of 22 held at 75% is Safe with 2 left', () {
      check(
        attended: 18,
        absent: 4,
        threshold: 0.75,
        percentage: 81.81818181818181,
        allowed: 2,
        label: AttendanceLabel.safe,
      );
    });

    test('15 attended of 20 held at 75% is Warning with 0 left', () {
      check(
        attended: 15,
        absent: 5,
        threshold: 0.75,
        percentage: 75,
        allowed: 0,
        label: AttendanceLabel.warning,
      );
    });

    test('14 attended of 20 held at 75% is Shortage', () {
      check(
        attended: 14,
        absent: 6,
        threshold: 0.75,
        percentage: 70,
        allowed: 0,
        label: AttendanceLabel.shortage,
      );
    });

    test('no held sessions is No data', () {
      check(
        attended: 0,
        absent: 0,
        threshold: 0.75,
        percentage: null,
        allowed: 0,
        label: AttendanceLabel.noData,
      );
    });

    test('20 attended of 20 held at 75% is Safe with 6 left', () {
      check(
        attended: 20,
        absent: 0,
        threshold: 0.75,
        percentage: 100,
        allowed: 6,
        label: AttendanceLabel.safe,
      );
    });

    test('7 of 10 at 70% is Warning, float-safe (not -1 or 1)', () {
      check(
        attended: 7,
        absent: 3,
        threshold: 0.70,
        percentage: 70,
        allowed: 0,
        label: AttendanceLabel.warning,
      );
    });

    test('cancelled records are ignored', () {
      final records = [
        ...buildAttendance(3, 1),
        buildRecord(id: 99, status: AttendanceStatus.cancelled),
        buildRecord(id: 100, status: AttendanceStatus.cancelled),
      ];
      final summary = summariseAttendance(
        records,
        threshold: 0.75,
        excusedCountsAsHeld: false,
      );
      expect(summary.attended, 3);
      expect(summary.held, 4);
    });

    test('excused is ignored when excusedCountsAsHeld is false', () {
      final records = [
        ...buildAttendance(3, 1),
        buildRecord(id: 99, status: AttendanceStatus.excused),
      ];
      final summary = summariseAttendance(
        records,
        threshold: 0.75,
        excusedCountsAsHeld: false,
      );
      expect(summary.held, 4);
      expect(summary.attended, 3);
    });

    test('excused counts as held but not attended when enabled', () {
      final records = [
        ...buildAttendance(3, 1),
        buildRecord(id: 99, status: AttendanceStatus.excused),
      ];
      final summary = summariseAttendance(
        records,
        threshold: 0.75,
        excusedCountsAsHeld: true,
      );
      expect(summary.held, 5);
      expect(summary.attended, 3);
      expect(summary.percentage, closeTo(60, 1e-9));
      expect(summary.label, AttendanceLabel.shortage);
    });
  });
}

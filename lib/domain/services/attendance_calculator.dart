import 'dart:math' as math;

import '../models/attendance_record.dart';
import '../models/enums.dart';

/// Computed attendance state for one course.
class AttendanceSummary {
  const AttendanceSummary({
    required this.attended,
    required this.held,
    required this.percentage,
    required this.allowedAbsences,
    required this.label,
  });

  final int attended;
  final int held;

  /// `null` when no session is held yet.
  final double? percentage;

  /// Further absences the student can take and stay at the threshold.
  final int allowedAbsences;
  final AttendanceLabel label;
}

/// Summarises [records] against [threshold] (a fraction such as `0.75`).
///
/// Cancelled sessions are always ignored. Excused sessions are ignored unless
/// [excusedCountsAsHeld] is true, in which case they count as held but not
/// attended.
AttendanceSummary summariseAttendance(
  List<AttendanceRecord> records, {
  required double threshold,
  required bool excusedCountsAsHeld,
}) {
  var attended = 0;
  var absent = 0;
  var excused = 0;

  for (final record in records) {
    switch (record.status) {
      case AttendanceStatus.attended:
        attended++;
      case AttendanceStatus.absent:
        absent++;
      case AttendanceStatus.excused:
        excused++;
      case AttendanceStatus.cancelled:
        break;
    }
  }

  final held = attended + absent + (excusedCountsAsHeld ? excused : 0);

  if (held == 0) {
    return const AttendanceSummary(
      attended: 0,
      held: 0,
      percentage: null,
      allowedAbsences: 0,
      label: AttendanceLabel.noData,
    );
  }

  final percentage = attended / held * 100;

  // Validation keeps the threshold inside (0, 1]; guard here anyway so a bad
  // value can never crash the screen.
  final safeThreshold = threshold <= 0 ? 1e-9 : threshold;
  final allowed = math.max(
    0,
    (attended / safeThreshold - held + 1e-9).floor(),
  );

  final AttendanceLabel label;
  if (attended / held < threshold - 1e-9) {
    label = AttendanceLabel.shortage;
  } else if (allowed == 0) {
    label = AttendanceLabel.warning;
  } else {
    label = AttendanceLabel.safe;
  }

  return AttendanceSummary(
    attended: attended,
    held: held,
    percentage: percentage,
    allowedAbsences: allowed,
    label: label,
  );
}

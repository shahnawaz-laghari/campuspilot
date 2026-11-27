import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/attendance_record.dart';
import '../domain/models/enums.dart';
import '../domain/services/attendance_calculator.dart';
import '../domain/services/reminder_planner.dart';
import 'providers.dart';

/// Marks attendance and posts a one-off warning notification when a course
/// first drops to Warning (FR-ATT-05).
class AttendanceActions {
  AttendanceActions(this._ref);

  final Ref _ref;

  Future<void> mark({
    required int courseId,
    required int classSlotId,
    required String date,
    required AttendanceStatus status,
  }) async {
    await _ref.read(attendanceRepositoryProvider).upsert(
      AttendanceRecord(
        classSlotId: classSlotId,
        date: date,
        status: status,
      ),
    );

    if (status == AttendanceStatus.cancelled) return;

    final course = _ref.read(coursesByIdProvider)[courseId];
    if (course == null) return;

    final slots = await _ref
        .read(classSlotRepositoryProvider)
        .getForCourse(courseId);
    final records = await _ref
        .read(attendanceRepositoryProvider)
        .getForSlots(slots.map((s) => s.id));
    final settings = _ref.read(settingsProvider).value;
    final summary = summariseAttendance(
      records,
      threshold: course.attendanceThreshold,
      excusedCountsAsHeld: settings?.excusedCountsAsHeld ?? false,
    );

    if (summary.label != AttendanceLabel.warning &&
        summary.label != AttendanceLabel.shortage) {
      return;
    }

    try {
      final now = _ref.read(clockProvider)();
      await _ref.read(reminderSchedulerProvider).schedule(
        ReminderPlan(
          notificationId: attendanceNotificationBase + courseId,
          fireAtUtc: now.add(const Duration(seconds: 1)),
          title: 'Attendance warning',
          body: '${course.code}: ${summary.percentage!.toStringAsFixed(1)}% '
              'attendance. Below the ${(course.attendanceThreshold * 100).toStringAsFixed(0)}% threshold.',
        ),
      );
    } on Object {
      // Best effort only.
    }
  }
}

final attendanceActionsProvider = Provider<AttendanceActions>(
  (ref) => AttendanceActions(ref),
);

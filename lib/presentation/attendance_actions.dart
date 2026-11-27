import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/attendance_record.dart';
import '../domain/models/class_slot.dart';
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

  /// Records attendance copied from the university LMS.
  ///
  /// A hidden slot with weekday 0 is used as the bucket for manual records. It
  /// never generates timetable sessions, but the attendance calculator sees it.
  Future<void> addManual({
    required int courseId,
    required String date,
    required AttendanceStatus status,
  }) async {
    final slots = await _ref
        .read(classSlotRepositoryProvider)
        .getForCourse(courseId);
    ClassSlot? marker;
    for (final slot in slots) {
      if (slot.weekday == 0) {
        marker = slot;
        break;
      }
    }
    if (marker == null) {
      final id = await _ref.read(classSlotRepositoryProvider).create(
        ClassSlot(
          courseId: courseId,
          weekday: 0,
          startMinutes: 0,
          endMinutes: 0,
          type: ClassType.lecture,
        ),
      );
      final refreshed = await _ref
          .read(classSlotRepositoryProvider)
          .getForCourse(courseId);
      for (final slot in refreshed) {
        if (slot.id == id) {
          marker = slot;
          break;
        }
      }
    }
    final target = marker;
    if (target == null) return;

    await mark(
      courseId: courseId,
      classSlotId: target.id,
      date: date,
      status: status,
    );
  }
}

final attendanceActionsProvider = Provider<AttendanceActions>(
  (ref) => AttendanceActions(ref),
);

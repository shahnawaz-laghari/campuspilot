import '../models/app_settings.dart';
import '../models/enums.dart';
import '../models/task.dart';

/// A reminder to hand to the platform scheduler.
class ReminderPlan {
  const ReminderPlan({
    required this.notificationId,
    required this.fireAtUtc,
    required this.title,
    required this.body,
  });

  final int notificationId;

  /// UTC instant at which the notification should fire.
  final DateTime fireAtUtc;
  final String title;
  final String body;

  @override
  String toString() =>
      'ReminderPlan($notificationId @ $fireAtUtc: $title / $body)';
}

/// Notification id fixed for the optional daily summary.
const int dailySummaryNotificationId = 1;

/// First id of the attendance-warning range (`900000 + courseId`).
const int attendanceNotificationBase = 900000;

/// Builds the reminder plans for [task].
///
/// Day-before reminders fire at [AppSettings.reminderTime] on the local date
/// before the due date; quizzes and exams also get a two-days-before reminder.
/// Plans that are not strictly in the future are dropped.
///
/// [toLocal] converts a UTC instant to a local wall-clock DateTime and
/// [toUtc] converts a local wall-clock DateTime back to UTC. Both are injected
/// so tests control the time zone.
List<ReminderPlan> planReminders(
  Task task,
  AppSettings settings,
  DateTime nowUtc, {
  required DateTime Function(DateTime utc) toLocal,
  required DateTime Function(DateTime localWall) toUtc,
}) {
  if (!task.reminderEnabled) return const [];
  if (task.status == TaskStatus.completed) return const [];

  final dueLocal = toLocal(task.dueAt);
  final plans = <ReminderPlan>[];

  void add(int slot, int daysBefore, {required bool early}) {
    final wall = _wallClockAt(dueLocal, daysBefore, settings.reminderTime);
    final fireAtUtc = toUtc(wall);
    if (!fireAtUtc.isAfter(nowUtc)) return;
    plans.add(
      ReminderPlan(
        notificationId: task.id * 10 + slot,
        fireAtUtc: fireAtUtc,
        title: early ? 'Coming up soon' : 'Due tomorrow',
        body: task.title,
      ),
    );
  }

  add(0, -1, early: false);
  if (task.type.hasEarlyReminder) {
    add(1, -2, early: true);
  }

  return plans;
}

/// Builds a local wall-clock DateTime [daysBefore] days before [dueLocal] at
/// [minutes] past midnight, with fields normalised across month boundaries.
DateTime _wallClockAt(DateTime dueLocal, int daysBefore, int minutes) {
  final date = DateTime.utc(
    dueLocal.year,
    dueLocal.month,
    dueLocal.day,
  ).add(Duration(days: daysBefore));
  return DateTime.utc(
    date.year,
    date.month,
    date.day,
    minutes ~/ 60,
    minutes % 60,
  );
}

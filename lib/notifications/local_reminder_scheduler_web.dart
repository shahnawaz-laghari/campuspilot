import '../domain/scheduler/reminder_scheduler.dart';
import '../domain/services/reminder_planner.dart';

/// Browser stub: notifications are not available in Chrome, but the in-app
/// reminder list keeps working and no code path crashes.
class LocalReminderScheduler implements ReminderScheduler {
  LocalReminderScheduler();

  static Future<LocalReminderScheduler> create() async =>
      LocalReminderScheduler();

  @override
  Future<void> cancel(int notificationId) async {}

  @override
  Future<void> cancelAll() async {}

  @override
  Future<bool> hasPermission() async => true;

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> schedule(ReminderPlan plan) async {}
}

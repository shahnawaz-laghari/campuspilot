import '../services/reminder_planner.dart';

/// Thin adapter over the platform notification plugin.
abstract class ReminderScheduler {
  /// Schedules [plan], replacing any existing notification with the same id.
  Future<void> schedule(ReminderPlan plan);

  /// Cancels one notification.
  Future<void> cancel(int notificationId);

  /// Cancels every notification owned by the app.
  Future<void> cancelAll();

  /// Whether the OS currently allows notifications.
  Future<bool> hasPermission();

  /// Asks the OS for permission. Returns whether it is now granted.
  Future<bool> requestPermission();
}

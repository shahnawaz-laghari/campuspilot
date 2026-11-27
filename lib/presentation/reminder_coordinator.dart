import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/app_settings.dart';
import '../domain/models/enums.dart';
import '../domain/models/task.dart';
import '../domain/services/reminder_planner.dart';
import 'providers.dart';

/// Keeps the platform notifications in sync with the task database.
///
/// Every failure is swallowed: a denied permission or a platform problem must
/// never break saving a task. The in-app reminder list always stays available.
class ReminderCoordinator {
  ReminderCoordinator(this._ref);

  final Ref _ref;

  Future<void> syncTask(Task task) async {
    try {
      final scheduler = _ref.read(reminderSchedulerProvider);
      await _cancelTaskIds(task);
      if (task.status == TaskStatus.completed) return;

      final settings =
          _ref.read(settingsProvider).value ?? const AppSettings();
      final plans = planReminders(
        task,
        settings,
        _ref.read(clockProvider)(),
        toLocal: _ref.read(toLocalProvider),
        toUtc: _ref.read(toUtcProvider),
      );
      for (final plan in plans) {
        await scheduler.schedule(plan);
      }
    } on Object {
      // Reminders are best-effort; the app remains fully usable.
    }
  }

  Future<void> cancelTask(Task task) async {
    try {
      await _cancelTaskIds(task);
    } on Object {
      // Ignore.
    }
  }

  Future<void> _cancelTaskIds(Task task) async {
    final scheduler = _ref.read(reminderSchedulerProvider);
    await scheduler.cancel(task.id * 10);
    await scheduler.cancel(task.id * 10 + 1);
  }

  /// Re-schedules everything; called on launch so reminders survive reboots.
  Future<void> rescheduleAll() async {
    try {
      final tasks = await _ref.read(taskRepositoryProvider).getAll();
      for (final task in tasks) {
        await syncTask(task);
      }
    } on Object {
      // Ignore.
    }
  }

  Future<bool> hasPermission() async {
    try {
      return await _ref.read(reminderSchedulerProvider).hasPermission();
    } on Object {
      return false;
    }
  }
}

/// Provider for the coordinator.
final reminderCoordinatorProvider = Provider<ReminderCoordinator>(
  (ref) => ReminderCoordinator(ref),
);

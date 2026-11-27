import 'package:equatable/equatable.dart';

/// App-wide settings with the defaults from SPEC.md 4.7 that still apply.
class AppSettings extends Equatable {
  const AppSettings({
    this.reminderTime = 18 * 60,
    this.dailySummaryEnabled = false,
    this.dailySummaryMinutes = 8 * 60,
    this.workloadCount = 3,
    this.workloadWindowDays = 3,
    this.onboardingDone = false,
  });

  /// Minutes from local midnight (default 18:00).
  final int reminderTime;
  final bool dailySummaryEnabled;
  final int dailySummaryMinutes;
  final int workloadCount;
  final int workloadWindowDays;
  final bool onboardingDone;

  AppSettings copyWith({
    int? reminderTime,
    bool? dailySummaryEnabled,
    int? dailySummaryMinutes,
    int? workloadCount,
    int? workloadWindowDays,
    bool? onboardingDone,
  }) {
    return AppSettings(
      reminderTime: reminderTime ?? this.reminderTime,
      dailySummaryEnabled: dailySummaryEnabled ?? this.dailySummaryEnabled,
      dailySummaryMinutes: dailySummaryMinutes ?? this.dailySummaryMinutes,
      workloadCount: workloadCount ?? this.workloadCount,
      workloadWindowDays: workloadWindowDays ?? this.workloadWindowDays,
      onboardingDone: onboardingDone ?? this.onboardingDone,
    );
  }

  @override
  List<Object?> get props => [
    reminderTime,
    dailySummaryEnabled,
    dailySummaryMinutes,
    workloadCount,
    workloadWindowDays,
    onboardingDone,
  ];
}

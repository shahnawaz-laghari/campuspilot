import 'package:equatable/equatable.dart';

import 'grading_scale.dart';

/// App-wide settings with the defaults from SPEC.md 4.7.
class AppSettings extends Equatable {
  const AppSettings({
    this.reminderTime = 18 * 60,
    this.dailySummaryEnabled = false,
    this.dailySummaryMinutes = 8 * 60,
    this.workloadCount = 3,
    this.workloadWindowDays = 3,
    this.excusedCountsAsHeld = false,
    this.gradingScale,
    this.onboardingDone = false,
  });

  /// Minutes from local midnight (default 18:00).
  final int reminderTime;

  /// Whether the optional daily summary notification is enabled.
  final bool dailySummaryEnabled;

  /// Minutes from local midnight (default 08:00).
  final int dailySummaryMinutes;
  final int workloadCount;
  final int workloadWindowDays;
  final bool excusedCountsAsHeld;

  /// `null` means "use [GradingScale.defaultScale]".
  final GradingScale? gradingScale;
  final bool onboardingDone;

  GradingScale get effectiveScale => gradingScale ?? GradingScale.defaultScale();

  AppSettings copyWith({
    int? reminderTime,
    bool? dailySummaryEnabled,
    int? dailySummaryMinutes,
    int? workloadCount,
    int? workloadWindowDays,
    bool? excusedCountsAsHeld,
    GradingScale? gradingScale,
    bool? onboardingDone,
  }) {
    return AppSettings(
      reminderTime: reminderTime ?? this.reminderTime,
      dailySummaryEnabled: dailySummaryEnabled ?? this.dailySummaryEnabled,
      dailySummaryMinutes:
          dailySummaryMinutes ?? this.dailySummaryMinutes,
      workloadCount: workloadCount ?? this.workloadCount,
      workloadWindowDays: workloadWindowDays ?? this.workloadWindowDays,
      excusedCountsAsHeld: excusedCountsAsHeld ?? this.excusedCountsAsHeld,
      gradingScale: gradingScale ?? this.gradingScale,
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
    excusedCountsAsHeld,
    gradingScale,
    onboardingDone,
  ];
}

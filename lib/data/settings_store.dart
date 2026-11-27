import 'package:shared_preferences/shared_preferences.dart';

import '../domain/models/app_settings.dart';
import '../domain/repositories/settings_repository.dart';

class SharedPrefsSettingsRepository implements SettingsRepository {
  SharedPrefsSettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const _kReminderTime = 'settings.reminderTime';
  static const _kDailySummaryEnabled = 'settings.dailySummaryEnabled';
  static const _kDailySummaryMinutes = 'settings.dailySummaryMinutes';
  static const _kWorkloadCount = 'settings.workloadCount';
  static const _kWorkloadWindowDays = 'settings.workloadWindowDays';
  static const _kOnboardingDone = 'settings.onboardingDone';

  @override
  Future<AppSettings> load() async {
    const defaults = AppSettings();
    return AppSettings(
      reminderTime: _prefs.getInt(_kReminderTime) ?? defaults.reminderTime,
      dailySummaryEnabled:
          _prefs.getBool(_kDailySummaryEnabled) ??
          defaults.dailySummaryEnabled,
      dailySummaryMinutes:
          _prefs.getInt(_kDailySummaryMinutes) ??
          defaults.dailySummaryMinutes,
      workloadCount: _prefs.getInt(_kWorkloadCount) ?? defaults.workloadCount,
      workloadWindowDays:
          _prefs.getInt(_kWorkloadWindowDays) ?? defaults.workloadWindowDays,
      onboardingDone:
          _prefs.getBool(_kOnboardingDone) ?? defaults.onboardingDone,
    );
  }

  @override
  Future<void> save(AppSettings settings) async {
    await _prefs.setInt(_kReminderTime, settings.reminderTime);
    await _prefs.setBool(
      _kDailySummaryEnabled,
      settings.dailySummaryEnabled,
    );
    await _prefs.setInt(_kDailySummaryMinutes, settings.dailySummaryMinutes);
    await _prefs.setInt(_kWorkloadCount, settings.workloadCount);
    await _prefs.setInt(_kWorkloadWindowDays, settings.workloadWindowDays);
    await _prefs.setBool(_kOnboardingDone, settings.onboardingDone);
  }
}

import '../models/app_settings.dart';

/// Persistence for app-wide settings.
abstract class SettingsRepository {
  Future<AppSettings> load();

  Future<void> save(AppSettings settings);
}

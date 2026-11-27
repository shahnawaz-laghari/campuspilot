import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'notifications/local_reminder_scheduler.dart';
import 'notifications/notification_permission.dart';
import 'presentation/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initialiseTimeZones();

  final preferences = await SharedPreferences.getInstance();
  final scheduler = await LocalReminderScheduler.create();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        reminderSchedulerProvider.overrideWithValue(scheduler),
      ],
      child: const CampusPilotApp(),
    ),
  );
}

import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/repositories/settings_repository.dart';
import 'package:campuspilot_app/domain/scheduler/reminder_scheduler.dart';
import 'package:campuspilot_app/domain/services/reminder_planner.dart';
import 'package:campuspilot_app/presentation/onboarding/onboarding_screen.dart';
import 'package:campuspilot_app/presentation/providers.dart';
import 'package:campuspilot_app/presentation/strings.dart';
import 'package:campuspilot_app/presentation/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeSettingsRepository implements SettingsRepository {
  AppSettings settings = const AppSettings();

  @override
  Future<AppSettings> load() async => settings;

  @override
  Future<void> save(AppSettings value) async => settings = value;
}

class _FakeScheduler implements ReminderScheduler {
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

void main() {
  testWidgets('onboarding shows three skippable steps and saves completion', (
    tester,
  ) async {
    final repository = _FakeSettingsRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(repository),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const OnboardingScreen(),
        ),
      ),
    );

    expect(find.text(S.onboardingTitle1), findsOneWidget);

    await tester.tap(find.text(S.next));
    await tester.pumpAndSettle();
    expect(find.text(S.onboardingTitle2), findsOneWidget);

    await tester.tap(find.text(S.next));
    await tester.pumpAndSettle();
    expect(find.text(S.onboardingTitle3), findsOneWidget);

    await tester.tap(find.text(S.getStarted));
    await tester.pumpAndSettle();
    expect(repository.settings.onboardingDone, isTrue);
  });
}

import 'dart:async';

import 'package:campuspilot_app/domain/models/app_settings.dart';
import 'package:campuspilot_app/domain/repositories/settings_repository.dart';
import 'package:campuspilot_app/domain/scheduler/reminder_scheduler.dart';
import 'package:campuspilot_app/domain/services/reminder_planner.dart';
import 'package:campuspilot_app/app.dart';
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

class _PendingSettingsRepository implements SettingsRepository {
  @override
  Future<AppSettings> load() => Completer<AppSettings>().future;

  @override
  Future<void> save(AppSettings settings) async {}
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

  testWidgets('dark theme uses readable text and navigation colours', (
    tester,
  ) async {
    final dark = AppTheme.dark();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _FakeSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
        ],
        child: MaterialApp(theme: dark, home: const OnboardingScreen()),
      ),
    );

    final title = tester.widget<Text>(find.text(S.onboardingTitle1));
    expect(title.style?.color, dark.colorScheme.onSurface);

    final selected = dark.navigationBarTheme.labelTextStyle?.resolve(<
      WidgetState
    >{WidgetState.selected})?.color;
    final unselected = dark.navigationBarTheme.labelTextStyle?.resolve(<
      WidgetState
    >{})?.color;
    expect(selected, dark.colorScheme.onPrimaryContainer);
    expect(unselected, dark.colorScheme.onSurfaceVariant);
  });

  testWidgets('loading shell ignores a deep browser route', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            _PendingSettingsRepository(),
          ),
          reminderSchedulerProvider.overrideWithValue(_FakeScheduler()),
        ],
        child: const CampusPilotApp(),
      ),
    );
    await tester.pump();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.onGenerateInitialRoutes, isNotNull);
  });
}

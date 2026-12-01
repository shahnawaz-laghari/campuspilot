import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../presentation/onboarding/onboarding_screen.dart';
import '../presentation/providers.dart';
import '../presentation/reminder_coordinator.dart';
import '../presentation/router.dart';
import '../presentation/semester_service.dart';
import '../presentation/strings.dart';
import '../presentation/theme.dart';
import '../presentation/widgets/empty_state.dart';

/// Root widget. Shows onboarding until it has been completed, then the router.
class CampusPilotApp extends ConsumerStatefulWidget {
  const CampusPilotApp({super.key});

  @override
  ConsumerState<CampusPilotApp> createState() => _CampusPilotAppState();
}

class _CampusPilotAppState extends ConsumerState<CampusPilotApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        await ref.read(semesterServiceProvider).ensureActive();
        await ref.read(reminderCoordinatorProvider).rescheduleAll();
      } on Object {
        // Startup repairs are best-effort; the UI remains usable and can
        // retry on the next launch.
      }
    });
  }

  /// Temporary non-router shell used while settings load, on error and during
  /// onboarding. On the web, WidgetsApp gives the browser URL
  /// (`platformDispatcher.defaultRouteName`) precedence over `initialRoute`,
  /// so supplying `initialRoute` alone is not enough. We generate the single
  /// initial route ourselves and ignore the URL; go_router reads the URL again
  /// as soon as the router-backed app takes over.
  MaterialApp _plainApp(Widget home) => MaterialApp(
    title: S.appName,
    theme: AppTheme.light(),
    darkTheme: AppTheme.dark(),
    themeMode: ThemeMode.system,
    onGenerateInitialRoutes: (initialRoute) => [
      MaterialPageRoute<dynamic>(
        settings: const RouteSettings(name: Navigator.defaultRouteName),
        builder: (_) => home,
      ),
    ],
    onGenerateRoute: (_) => MaterialPageRoute<dynamic>(builder: (_) => home),
  );

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final router = ref.watch(routerProvider);

    return settings.when(
      loading: () => _plainApp(
        const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      error: (error, stack) => _plainApp(const Scaffold(body: ErrorState())),
      data: (value) {
        if (!value.onboardingDone) {
          return _plainApp(const OnboardingScreen());
        }
        return MaterialApp.router(
          title: S.appName,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: ThemeMode.system,
          routerConfig: router,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}

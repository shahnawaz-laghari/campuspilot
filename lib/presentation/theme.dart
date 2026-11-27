import 'package:flutter/material.dart';

import '../domain/models/enums.dart';

/// Flat, calm Material 3 theme: no shadows, no heavy borders, rounded surfaces.
abstract final class AppTheme {
  static const seed = Color(0xFF00796B);

  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      visualDensity: VisualDensity.standard,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: scheme.surface,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surfaceContainerLow,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
      ),
      listTileTheme: ListTileThemeData(
        minVerticalPadding: 12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        elevation: 0,
        backgroundColor: scheme.surfaceContainerLow,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLowest,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        isDense: false,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(64, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        space: 1,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

/// Semantic colours for status chips. Always paired with text and an icon.
abstract final class StatusColors {
  static Color background(BuildContext context, AttendanceLabel label) {
    final scheme = Theme.of(context).colorScheme;
    return switch (label) {
      AttendanceLabel.safe => scheme.secondaryContainer,
      AttendanceLabel.warning => const Color(0xFFFFE0B2),
      AttendanceLabel.shortage => scheme.errorContainer,
      AttendanceLabel.noData => scheme.surfaceContainerHighest,
    };
  }

  static Color foreground(BuildContext context, AttendanceLabel label) {
    final scheme = Theme.of(context).colorScheme;
    return switch (label) {
      AttendanceLabel.safe => scheme.onSecondaryContainer,
      AttendanceLabel.warning => const Color(0xFF6D4C00),
      AttendanceLabel.shortage => scheme.onErrorContainer,
      AttendanceLabel.noData => scheme.onSurfaceVariant,
    };
  }

  static IconData icon(AttendanceLabel label) => switch (label) {
    AttendanceLabel.safe => Icons.check_circle_outline,
    AttendanceLabel.warning => Icons.warning_amber_rounded,
    AttendanceLabel.shortage => Icons.error_outline,
    AttendanceLabel.noData => Icons.remove_circle_outline,
  };
}

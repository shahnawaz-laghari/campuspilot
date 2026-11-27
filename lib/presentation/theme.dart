import 'package:flutter/material.dart';

import '../domain/models/enums.dart';

/// Material 3 light and dark themes with a teal seed.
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
      cardTheme: CardThemeData(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        clipBehavior: Clip.antiAlias,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
        isDense: true,
      ),
      listTileTheme: const ListTileThemeData(
        minVerticalPadding: 10,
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

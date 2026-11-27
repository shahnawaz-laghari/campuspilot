import 'dart:convert';

import 'package:equatable/equatable.dart';

/// One row of a grading scale: a minimum percentage and its letter/points.
class GradingScaleEntry extends Equatable {
  const GradingScaleEntry({
    required this.minPercent,
    required this.letter,
    required this.points,
  });

  final double minPercent;
  final String letter;
  final double points;

  Map<String, Object?> toJson() => {
    'min': minPercent,
    'letter': letter,
    'points': points,
  };

  factory GradingScaleEntry.fromJson(Map<String, Object?> json) {
    return GradingScaleEntry(
      minPercent: (json['min'] as num).toDouble(),
      letter: json['letter'] as String,
      points: (json['points'] as num).toDouble(),
    );
  }

  GradingScaleEntry copyWith({double? minPercent, String? letter, double? points}) {
    return GradingScaleEntry(
      minPercent: minPercent ?? this.minPercent,
      letter: letter ?? this.letter,
      points: points ?? this.points,
    );
  }

  @override
  List<Object?> get props => [minPercent, letter, points];
}

/// An ordered grading scale. Entries are kept sorted by [minPercent] descending.
class GradingScale extends Equatable {
  GradingScale(List<GradingScaleEntry> entries)
    : entries = List.unmodifiable(
        [...entries]..sort((a, b) => b.minPercent.compareTo(a.minPercent)),
      );

  final List<GradingScaleEntry> entries;

  /// The default scale from SPEC.md 4.4.
  factory GradingScale.defaultScale() => GradingScale(const [
    GradingScaleEntry(minPercent: 85, letter: 'A', points: 4.00),
    GradingScaleEntry(minPercent: 80, letter: 'A-', points: 3.67),
    GradingScaleEntry(minPercent: 75, letter: 'B+', points: 3.33),
    GradingScaleEntry(minPercent: 71, letter: 'B', points: 3.00),
    GradingScaleEntry(minPercent: 68, letter: 'B-', points: 2.67),
    GradingScaleEntry(minPercent: 64, letter: 'C+', points: 2.33),
    GradingScaleEntry(minPercent: 61, letter: 'C', points: 2.00),
    GradingScaleEntry(minPercent: 58, letter: 'C-', points: 1.67),
    GradingScaleEntry(minPercent: 54, letter: 'D+', points: 1.33),
    GradingScaleEntry(minPercent: 50, letter: 'D', points: 1.00),
    GradingScaleEntry(minPercent: 0, letter: 'F', points: 0.00),
  ]);

  String toJsonString() => jsonEncode(toJson());

  Map<String, Object?> toJson() => {
    'entries': [for (final e in entries) e.toJson()],
  };

  factory GradingScale.fromJson(Map<String, Object?> json) {
    final raw = json['entries'];
    if (raw is! List) {
      throw const FormatException('Grading scale is missing "entries"');
    }
    final entries = raw
        .cast<Map<String, Object?>>()
        .map(GradingScaleEntry.fromJson)
        .toList();
    if (entries.isEmpty) {
      throw const FormatException('Grading scale cannot be empty');
    }
    return GradingScale(entries);
  }

  factory GradingScale.fromJsonString(String source) =>
      GradingScale.fromJson(jsonDecode(source) as Map<String, Object?>);

  GradingScale copyWith({List<GradingScaleEntry>? entries}) =>
      GradingScale(entries ?? this.entries);

  @override
  List<Object?> get props => [entries];
}

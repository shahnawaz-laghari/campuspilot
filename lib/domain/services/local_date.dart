/// Helpers for working with local calendar dates without touching the clock.
library;

/// A local calendar date (year, month, day) represented as a UTC midnight so
/// day arithmetic is exact and never affected by daylight-saving shifts.
DateTime localDateOf(DateTime value) =>
    DateTime.utc(value.year, value.month, value.day);

/// Whole days between two local calendar dates (b - a).
int daysBetweenLocal(DateTime a, DateTime b) =>
    localDateOf(b).difference(localDateOf(a)).inDays;

/// Formats a local date as `YYYY-MM-DD`, the format used in the database.
String encodeLocalDate(DateTime localDate) {
  final y = localDate.year.toString().padLeft(4, '0');
  final m = localDate.month.toString().padLeft(2, '0');
  final d = localDate.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

/// Parses `YYYY-MM-DD` into a UTC-midnight calendar date. Throws
/// [FormatException] on malformed input.
DateTime decodeLocalDate(String value) {
  final parts = value.split('-');
  if (parts.length != 3) {
    throw FormatException('Invalid date: $value');
  }
  final y = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  final d = int.tryParse(parts[2]);
  if (y == null || m == null || d == null) {
    throw FormatException('Invalid date: $value');
  }
  final parsed = DateTime.utc(y, m, d);
  if (parsed.year != y || parsed.month != m || parsed.day != d) {
    throw FormatException('Invalid date: $value');
  }
  return parsed;
}

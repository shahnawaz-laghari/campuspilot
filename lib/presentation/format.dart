import 'package:intl/intl.dart';

/// Presentation-only date/time formatting. All inputs are already local.
abstract final class Fmt {
  static final _dateTime = DateFormat('EEE d MMM - h:mm a');
  static final _date = DateFormat('EEE d MMM yyyy');
  static final _time = DateFormat('h:mm a');

  static String dateTime(DateTime local) => _dateTime.format(local);
  static String date(DateTime local) => _date.format(local);

  static String bytes(int size) {
    if (size < 1024) return '$size B';
    if (size < 1024 * 1024) {
      return '${(size / 1024).toStringAsFixed(1)} KB';
    }
    return '${(size / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  /// Minutes from midnight shown in 12-hour time, e.g. `6:00 PM`.
  static String minutes(int totalMinutes) {
    final minutes = totalMinutes % (24 * 60);
    return _time.format(
      DateTime(2020, 1, 1, minutes ~/ 60, minutes % 60),
    );
  }
}

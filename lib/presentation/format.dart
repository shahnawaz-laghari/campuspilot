import 'package:intl/intl.dart';

/// Presentation-only date formatting. All inputs are already local.
abstract final class Fmt {
  static final _dateTime = DateFormat('EEE d MMM · HH:mm');
  static final _date = DateFormat('EEE d MMM yyyy');
  static final _shortDate = DateFormat('d MMM');
  static final _time = DateFormat('HH:mm');
  static final _day = DateFormat('EEEE');

  static String dateTime(DateTime local) => _dateTime.format(local);
  static String date(DateTime local) => _date.format(local);
  static String shortDate(DateTime local) => _shortDate.format(local);
  static String time(DateTime local) => _time.format(local);
  static String day(DateTime local) => _day.format(local);

  static String percent(double? value) =>
      value == null ? '—' : '${value.toStringAsFixed(1)}%';

  static String minutes(int minutes) {
    final h = (minutes ~/ 60) % 24;
    final m = minutes % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
  }

  static DateTime atStartOfDay(DateTime local) =>
      DateTime(local.year, local.month, local.day);

  static DateTime withTime(DateTime day, int minutes) => DateTime(
    day.year,
    day.month,
    day.day,
    (minutes ~/ 60) % 24,
    minutes % 60,
  );

  static String countdownDays(int days) {
    if (days < 0) return 'Past';
    if (days == 0) return 'Today';
    if (days == 1) return 'Tomorrow';
    return 'in $days days';
  }
}

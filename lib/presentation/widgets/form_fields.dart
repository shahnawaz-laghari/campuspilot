import 'package:flutter/material.dart';

import '../format.dart';
import '../strings.dart';

/// Picks a local date and time. Returns null when the user cancels.
Future<DateTime?> pickDateTime(
  BuildContext context, {
  required DateTime initial,
}) async {
  final date = await showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
    helpText: S.taskDueDate,
  );
  if (date == null || !context.mounted) return null;

  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(initial),
    helpText: S.taskDueTime,
  );
  if (time == null) return null;

  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}

/// Picks a local date only. Returns null when the user cancels.
Future<DateTime?> pickDate(
  BuildContext context, {
  required DateTime initial,
  String? helpText,
}) {
  return showDatePicker(
    context: context,
    initialDate: initial,
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
    helpText: helpText,
  );
}

Future<int?> pickMinutes(
  BuildContext context, {
  required int initialMinutes,
}) async {
  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay(
      hour: (initialMinutes ~/ 60) % 24,
      minute: initialMinutes % 60,
    ),
  );
  if (time == null) return null;
  return time.hour * 60 + time.minute;
}

/// A tappable form field that shows a formatted date and opens a picker.
class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.value,
    required this.onPicked,
    this.errorText,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onPicked;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final picked = await pickDate(
          context,
          initial: value ?? DateTime.now(),
          helpText: label,
        );
        if (picked != null) onPicked(picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          suffixIcon: const Icon(Icons.calendar_today_outlined),
        ),
        child: Text(value == null ? '—' : Fmt.date(value!)),
      ),
    );
  }
}

/// A tappable form field that shows a formatted time and opens a picker.
class TimeField extends StatelessWidget {
  const TimeField({
    super.key,
    required this.label,
    required this.minutes,
    required this.onPicked,
    this.errorText,
  });

  final String label;
  final int? minutes;
  final ValueChanged<int> onPicked;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final picked = await pickMinutes(
          context,
          initialMinutes: minutes ?? 18 * 60,
        );
        if (picked != null) onPicked(picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          suffixIcon: const Icon(Icons.schedule_outlined),
        ),
        child: Text(minutes == null ? '—' : Fmt.minutes(minutes!)),
      ),
    );
  }
}

/// A tappable form field for a date and time together.
class DateTimeField extends StatelessWidget {
  const DateTimeField({
    super.key,
    required this.label,
    required this.value,
    required this.onPicked,
    this.errorText,
    this.onClear,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onPicked;
  final String? errorText;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final picked = await pickDateTime(
          context,
          initial: value ?? DateTime.now(),
        );
        if (picked != null) onPicked(picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          suffixIcon: onClear != null && value != null
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: onClear,
                  tooltip: 'Clear',
                )
              : const Icon(Icons.event_outlined),
        ),
        child: Text(value == null ? '—' : Fmt.dateTime(value!)),
      ),
    );
  }
}

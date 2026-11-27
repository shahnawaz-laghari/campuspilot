import '../models/class_slot.dart';
import 'local_date.dart';

/// A concrete occurrence of a weekly [ClassSlot].
class ClassSession {
  const ClassSession({required this.slot, required this.date});

  final ClassSlot slot;

  /// Local calendar date (UTC midnight representation).
  final DateTime date;
}

/// Expands a weekly [slot] into concrete sessions from
/// [semesterStartLocal] up to and including [untilLocal].
List<ClassSession> generateSessions(
  ClassSlot slot,
  DateTime semesterStartLocal,
  DateTime untilLocal,
) {
  final start = localDateOf(semesterStartLocal);
  final until = localDateOf(untilLocal);
  if (until.isBefore(start)) return const [];

  var cursor = start;
  var guard = 0;
  while (cursor.weekday != slot.weekday) {
    cursor = cursor.add(const Duration(days: 1));
    guard++;
    if (guard > 7) return const [];
  }

  final sessions = <ClassSession>[];
  while (!cursor.isAfter(until)) {
    sessions.add(ClassSession(slot: slot, date: cursor));
    cursor = cursor.add(const Duration(days: 7));
  }
  return sessions;
}

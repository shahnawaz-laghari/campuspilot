import '../models/enums.dart';
import '../models/task.dart';
import 'local_date.dart';

/// The three pending groups shown on the Today screen.
class TodayGroups {
  const TodayGroups({
    required this.overdue,
    required this.dueToday,
    required this.next7Days,
  });

  final List<Task> overdue;
  final List<Task> dueToday;
  final List<Task> next7Days;

  bool get isEmpty =>
      overdue.isEmpty && dueToday.isEmpty && next7Days.isEmpty;
}

/// Groups pending tasks into overdue, due today and the next seven days.
///
/// [toLocal] converts a UTC instant to local wall-clock time; tests inject a
/// fixed offset so results never depend on the machine's time zone.
/// Each group is sorted by due instant ascending.
TodayGroups groupForToday(
  List<Task> tasks,
  DateTime nowUtc, {
  required DateTime Function(DateTime utc) toLocal,
}) {
  final nowLocal = toLocal(nowUtc);
  final today = localDateOf(nowLocal);

  final overdue = <Task>[];
  final dueToday = <Task>[];
  final next7Days = <Task>[];

  for (final task in tasks) {
    if (task.status == TaskStatus.completed) continue;

    if (task.dueAt.isBefore(nowUtc)) {
      overdue.add(task);
      continue;
    }

    final dueLocalDate = localDateOf(toLocal(task.dueAt));
    final delta = daysBetweenLocal(today, dueLocalDate);
    if (delta == 0) {
      dueToday.add(task);
    } else if (delta > 0 && delta <= 7) {
      next7Days.add(task);
    }
  }

  int byDue(Task a, Task b) => a.dueAt.compareTo(b.dueAt);
  overdue.sort(byDue);
  dueToday.sort(byDue);
  next7Days.sort(byDue);

  return TodayGroups(
    overdue: overdue,
    dueToday: dueToday,
    next7Days: next7Days,
  );
}

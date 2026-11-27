import '../models/enums.dart';
import '../models/task.dart';
import 'local_date.dart';

/// Returns the not-completed graded items that fall inside a tight window, or
/// `null` when the workload is acceptable.
///
/// A warning exists when any [count] consecutive items by due date span fewer
/// than [windowDays] local calendar days.
List<Task>? workloadWarning(
  List<Task> tasks,
  int count,
  int windowDays,
  DateTime Function(DateTime utc) toLocal,
) {
  if (count <= 0 || windowDays <= 0) return null;

  final items = tasks
      .where((t) => t.status != TaskStatus.completed && t.type.isGraded)
      .toList()
    ..sort((a, b) => a.dueAt.compareTo(b.dueAt));

  if (items.length < count) return null;

  for (var i = 0; i + count <= items.length; i++) {
    final first = localDateOf(toLocal(items[i].dueAt));
    final last = localDateOf(toLocal(items[i + count - 1].dueAt));
    final span = last.difference(first).inDays;
    if (span < windowDays) {
      return items.sublist(i, i + count);
    }
  }
  return null;
}

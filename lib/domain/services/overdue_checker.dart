import '../models/enums.dart';
import '../models/task.dart';

/// A task is overdue when its due instant has passed and it is not completed.
///
/// The comparison is strict: a task due exactly now is not yet overdue.
bool isOverdue(Task task, DateTime nowUtc) =>
    task.status != TaskStatus.completed && task.dueAt.isBefore(nowUtc);

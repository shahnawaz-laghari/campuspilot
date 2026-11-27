import '../models/enums.dart';
import '../models/task.dart';

/// Immutable set of task filters. A `null` field means "any".
class TaskFilter {
  const TaskFilter({
    this.courseId,
    this.type,
    this.priority,
    this.status,
    this.query = '',
  });

  final int? courseId;
  final TaskType? type;
  final Priority? priority;
  final TaskStatus? status;
  final String query;

  bool get hasQuery => query.trim().isNotEmpty;

  TaskFilter copyWith({
    int? courseId,
    TaskType? type,
    Priority? priority,
    TaskStatus? status,
    String? query,
    bool clearCourse = false,
    bool clearType = false,
    bool clearPriority = false,
    bool clearStatus = false,
  }) {
    return TaskFilter(
      courseId: clearCourse ? null : (courseId ?? this.courseId),
      type: clearType ? null : (type ?? this.type),
      priority: clearPriority ? null : (priority ?? this.priority),
      status: clearStatus ? null : (status ?? this.status),
      query: query ?? this.query,
    );
  }
}

/// Applies [filter] to [tasks]. Course, type, priority and status must all
/// match; the text query matches the title case-insensitively.
List<Task> filterTasks(List<Task> tasks, TaskFilter filter) {
  final query = filter.query.trim().toLowerCase();
  return tasks.where((task) {
    if (filter.courseId != null && task.courseId != filter.courseId) {
      return false;
    }
    if (filter.type != null && task.type != filter.type) return false;
    if (filter.priority != null && task.priority != filter.priority) {
      return false;
    }
    if (filter.status != null && task.status != filter.status) return false;
    if (query.isNotEmpty && !task.title.toLowerCase().contains(query)) {
      return false;
    }
    return true;
  }).toList();
}

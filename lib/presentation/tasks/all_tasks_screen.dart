import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/task.dart';
import '../../domain/services/overdue_checker.dart';
import '../../domain/services/task_filter.dart';
import '../labels.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_tile.dart';

class AllTasksScreen extends ConsumerStatefulWidget {
  const AllTasksScreen({super.key});

  @override
  ConsumerState<AllTasksScreen> createState() => _AllTasksScreenState();
}

class _AllTasksScreenState extends ConsumerState<AllTasksScreen> {
  final _search = TextEditingController();
  TaskFilter _filter = const TaskFilter();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(tasksProvider).value ?? const <Task>[];
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];
    final coursesById = ref.watch(coursesByIdProvider);
    final toLocal = ref.watch(toLocalProvider);
    final now = ref.watch(clockProvider)();

    final filtered = filterTasks(tasks, _filter);

    return Scaffold(
      appBar: AppBar(title: const Text(S.allTasks)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              controller: _search,
              decoration: InputDecoration(
                hintText: S.searchHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _search.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _search.clear();
                          setState(
                            () => _filter = _filter.copyWith(query: ''),
                          );
                        },
                      ),
              ),
              onChanged: (value) =>
                  setState(() => _filter = _filter.copyWith(query: value)),
            ),
          ),
          _FilterBar(
            filter: _filter,
            courses: courses,
            onChanged: (value) => setState(() => _filter = value),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const EmptyState(message: S.noMatchingTasks)
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final task = filtered[index];
                      return TaskTile(
                        task: task,
                        dueLocal: toLocal(task.dueAt),
                        overdue: isOverdue(task, now),
                        course: coursesById[task.courseId],
                        onTap: () => context.push('/tasks/${task.id}'),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.filter,
    required this.courses,
    required this.onChanged,
  });

  final TaskFilter filter;
  final List<Course> courses;
  final ValueChanged<TaskFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: const Text(S.clearFilters),
      shape: const Border(),
      collapsedShape: const Border(),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _Dropdown<int>(
              label: S.filterCourse,
              value: filter.courseId,
              items: {
                for (final course in courses) course.id: course.code,
              },
              onChanged: (value) => onChanged(
                value == null
                    ? filter.copyWith(clearCourse: true)
                    : filter.copyWith(courseId: value),
              ),
            ),
            _Dropdown<TaskType>(
              label: S.filterType,
              value: filter.type,
              items: {
                for (final type in TaskType.values)
                  type: Labels.taskType(type),
              },
              onChanged: (value) => onChanged(
                value == null
                    ? filter.copyWith(clearType: true)
                    : filter.copyWith(type: value),
              ),
            ),
            _Dropdown<Priority>(
              label: S.filterPriority,
              value: filter.priority,
              items: {
                for (final priority in Priority.values)
                  priority: Labels.priority(priority),
              },
              onChanged: (value) => onChanged(
                value == null
                    ? filter.copyWith(clearPriority: true)
                    : filter.copyWith(priority: value),
              ),
            ),
            _Dropdown<TaskStatus>(
              label: S.filterStatus,
              value: filter.status,
              items: {
                for (final status in TaskStatus.values)
                  status: Labels.taskStatus(status),
              },
              onChanged: (value) => onChanged(
                value == null
                    ? filter.copyWith(clearStatus: true)
                    : filter.copyWith(status: value),
              ),
            ),
            ActionChip(
              avatar: const Icon(Icons.clear_all, size: 18),
              label: const Text(S.clearFilters),
              onPressed: () => onChanged(TaskFilter(query: filter.query)),
            ),
          ],
        ),
      ],
    );
  }
}

class _Dropdown<T> extends StatelessWidget {
  const _Dropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final T? value;
  final Map<T, String> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: DropdownButton<T?>(
        value: value,
        isExpanded: true,
        hint: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        items: [
          DropdownMenuItem<T?>(
            value: null,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          for (final entry in items.entries)
            DropdownMenuItem<T?>(
              value: entry.key,
              child: Text(
                entry.value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
        onChanged: onChanged,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/models/task.dart';
import '../../domain/services/overdue_checker.dart';
import '../providers.dart';
import '../strings.dart';
import '../today/quick_add_sheet.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_tile.dart';

class CourseTasksTab extends ConsumerWidget {
  const CourseTasksTab({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = (ref.watch(tasksProvider).value ?? const <Task>[])
        .where((task) => task.courseId == course.id)
        .toList();
    final toLocal = ref.watch(toLocalProvider);
    final now = ref.watch(clockProvider)();

    return Column(
      children: [
        Expanded(
          child: tasks.isEmpty
              ? const EmptyState(message: S.noTasksYet, icon: Icons.task_alt)
              : ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) => TaskTile(
                    task: tasks[index],
                    dueLocal: toLocal(tasks[index].dueAt),
                    overdue: isOverdue(tasks[index], now),
                    course: course,
                    onTap: () => context.push('/tasks/${tasks[index].id}'),
                  ),
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => showQuickAddSheet(context),
              icon: const Icon(Icons.add),
              label: const Text(S.addTask),
            ),
          ),
        ),
      ],
    );
  }
}

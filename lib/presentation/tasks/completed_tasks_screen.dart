import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/enums.dart';
import '../../domain/models/task.dart';
import '../providers.dart';
import '../reminder_coordinator.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_tile.dart';

class CompletedTasksScreen extends ConsumerWidget {
  const CompletedTasksScreen({super.key});

  Future<void> _restore(
    BuildContext context,
    WidgetRef ref,
    Task task,
  ) async {
    final restored = task.copyWith(
      status: TaskStatus.notStarted,
      clearCompletedAt: true,
      updatedAt: ref.read(clockProvider)(),
    );
    await ref.read(taskRepositoryProvider).update(restored);
    await ref.read(reminderCoordinatorProvider).syncTask(restored);
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(S.restore)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider).value ?? const <Task>[];
    final completed = tasks
        .where((task) => task.status == TaskStatus.completed)
        .toList()
      ..sort(
        (a, b) => (b.completedAt ?? b.updatedAt).compareTo(
          a.completedAt ?? a.updatedAt,
        ),
      );
    final coursesById = ref.watch(coursesByIdProvider);
    final toLocal = ref.watch(toLocalProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(S.completedTasks)),
      body: completed.isEmpty
          ? const EmptyState(message: S.noCompletedTasks, icon: Icons.task_alt)
          : ListView.builder(
              itemCount: completed.length,
              itemBuilder: (context, index) {
                final task = completed[index];
                return TaskTile(
                  task: task,
                  dueLocal: toLocal(task.dueAt),
                  overdue: false,
                  course: coursesById[task.courseId],
                  onTap: () => context.push('/tasks/${task.id}'),
                  trailing: IconButton(
                    onPressed: () => _restore(context, ref, task),
                    icon: const Icon(Icons.restore),
                    tooltip: S.restore,
                  ),
                );
              },
            ),
    );
  }
}

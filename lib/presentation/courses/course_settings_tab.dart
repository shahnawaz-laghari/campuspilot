import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/confirm_dialog.dart';

class CourseSettingsTab extends ConsumerWidget {
  const CourseSettingsTab({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          '${course.code} · ${course.creditHours.toStringAsFixed(1)} credits',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () => context.push('/courses/${course.id}/edit'),
          icon: const Icon(Icons.tune),
          label: const Text(S.editCourse),
        ),
        const SizedBox(height: 16),
        Card(
          child: SwitchListTile(
            title: const Text(S.archive),
            value: course.archived,
            onChanged: (value) async {
              await ref
                  .read(courseRepositoryProvider)
                  .update(course.copyWith(archived: value));
            },
          ),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: theme.colorScheme.error,
          ),
          onPressed: () => _deleteCourse(context, ref),
          icon: const Icon(Icons.delete_forever_outlined),
          label: const Text(S.delete),
        ),
      ],
    );
  }

  Future<void> _deleteCourse(BuildContext context, WidgetRef ref) async {
    final counts = await ref
        .read(courseRepositoryProvider)
        .deleteCounts(course.id);
    if (!context.mounted) return;
    final body = 'This will also delete ${counts.tasks} task(s).';
    final confirmed = await showConfirmDialog(
      context,
      title: S.deleteCourseTitle,
      body: body,
    );
    if (!confirmed || !context.mounted) return;
    await ref.read(courseRepositoryProvider).delete(course.id);
    if (context.mounted) context.go('/courses');
  }
}

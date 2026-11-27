import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/models/grading_category.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/confirm_dialog.dart';

class CourseSettingsTab extends ConsumerWidget {
  const CourseSettingsTab({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories =
        ref.watch(categoriesProvider(course.id)).value ??
        const <GradingCategory>[];
    final total = categories.fold<double>(0, (sum, c) => sum + c.weight);
    final valid = (total - 100).abs() <= 0.001;
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(S.gradingScheme, style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(
          '${S.gradingSchemeTotal}: ${total.toStringAsFixed(1)}%',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: valid ? theme.colorScheme.primary : theme.colorScheme.error,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (!valid)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              S.weightsInvalid,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
        const SizedBox(height: 8),
        if (categories.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              S.noCategories,
              style: theme.textTheme.bodySmall,
            ),
          )
        else
          for (final category in categories)
            Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                title: Text(category.name),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${category.weight.toStringAsFixed(1)}%'),
                    IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: S.edit,
                      onPressed: () => _editCategory(context, ref, category),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: S.delete,
                      onPressed: () async {
                        final confirmed = await showConfirmDialog(
                          context,
                          title: S.delete,
                          body: category.name,
                        );
                        if (!confirmed) return;
                        await ref
                            .read(gradingCategoryRepositoryProvider)
                            .delete(category.id);
                      },
                    ),
                  ],
                ),
              ),
            ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => _editCategory(context, ref, null),
          icon: const Icon(Icons.add),
          label: const Text(S.addCategory),
        ),
        const SizedBox(height: 24),
        Text(S.attendanceThreshold, style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text('${(course.attendanceThreshold * 100).toStringAsFixed(0)}%'),
        const SizedBox(height: 4),
        Text(
          '${S.targetGrade}: '
          '${course.targetGrade == null ? '—' : '${(course.targetGrade! * 100).toStringAsFixed(0)}%'}',
        ),
        const SizedBox(height: 8),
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

  Future<void> _editCategory(
    BuildContext context,
    WidgetRef ref,
    GradingCategory? existing,
  ) async {
    final result = await showDialog<(String, double)>(
      context: context,
      builder: (context) => _CategoryDialog(existing: existing),
    );
    if (result == null) return;
    final repository = ref.read(gradingCategoryRepositoryProvider);
    if (existing == null) {
      await repository.create(
        GradingCategory(
          courseId: course.id,
          name: result.$1,
          weight: result.$2,
        ),
      );
    } else {
      await repository.update(
        existing.copyWith(name: result.$1, weight: result.$2),
      );
    }
  }

  Future<void> _deleteCourse(BuildContext context, WidgetRef ref) async {
    final counts = await ref
        .read(courseRepositoryProvider)
        .deleteCounts(course.id);
    if (!context.mounted) return;
    final body = S.deleteCourseBody
        .replaceFirst('%s', counts.tasks.toString())
        .replaceFirst('%s', counts.attendanceRecords.toString())
        .replaceFirst('%s', counts.gradedItems.toString());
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

class _CategoryDialog extends StatefulWidget {
  const _CategoryDialog({this.existing});

  final GradingCategory? existing;

  @override
  State<_CategoryDialog> createState() => _CategoryDialogState();
}

class _CategoryDialogState extends State<_CategoryDialog> {
  late final TextEditingController _name;
  late final TextEditingController _weight;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.existing?.name ?? '');
    _weight = TextEditingController(
      text: widget.existing?.weight.toStringAsFixed(1) ?? '',
    );
  }

  @override
  void dispose() {
    _name.dispose();
    _weight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.existing == null ? S.addCategory : S.gradingScheme,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _name,
            autofocus: true,
            decoration: const InputDecoration(labelText: S.categoryName),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _weight,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: S.weightPercent),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(S.cancel),
        ),
        FilledButton(
          onPressed: () {
            final weight = double.tryParse(_weight.text.trim());
            if (_name.text.trim().isEmpty || weight == null || weight <= 0) {
              return;
            }
            Navigator.of(context).pop((_name.text.trim(), weight));
          },
          child: const Text(S.save),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/app_settings.dart';
import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/grading_category.dart';
import '../../domain/models/grading_scale.dart';
import '../../domain/models/task.dart';
import '../../domain/services/gpa_calculator.dart';
import '../../domain/services/grade_calculator.dart';
import '../format.dart';
import '../providers.dart';
import '../strings.dart';

class GradesTab extends ConsumerStatefulWidget {
  const GradesTab({super.key, required this.course});

  final Course course;

  @override
  ConsumerState<GradesTab> createState() => _GradesTabState();
}

class _GradesTabState extends ConsumerState<GradesTab> {
  late final TextEditingController _target;

  @override
  void initState() {
    super.initState();
    final target = widget.course.targetGrade;
    _target = TextEditingController(
      text: target == null ? '' : (target * 100).toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _target.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final course = widget.course;
    final grade = ref.watch(gradeResultProvider(course.id));
    final categories =
        ref.watch(categoriesProvider(course.id)).value ??
        const <GradingCategory>[];
    final tasks = (ref.watch(tasksProvider).value ?? const <Task>[])
        .where((task) => task.courseId == course.id)
        .toList();
    final scale =
        (ref.watch(settingsProvider).value ?? const AppSettings())
            .effectiveScale;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        switch (grade) {
          GradeWeightsInvalid() => Card(
            color: theme.colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                S.weightsInvalid,
                style: TextStyle(color: theme.colorScheme.onErrorContainer),
              ),
            ),
          ),
          GradeNoData() => Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(S.noGradesYet),
            ),
          ),
          final GradeOk ok => _RunningGradeCard(grade: ok, scale: scale),
        },
        const SizedBox(height: 16),
        Text(S.categoryBreakdown, style: theme.textTheme.titleMedium),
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
            _CategoryRow(category: category, tasks: tasks),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _addScore(context, ref, tasks, categories),
                icon: const Icon(Icons.add),
                label: const Text(S.enterScore),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.tonalIcon(
                onPressed: categories.isEmpty
                    ? null
                    : () => _addManualGrade(context, ref, categories),
                icon: const Icon(Icons.school_outlined),
                label: const Text(S.fromLms),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(S.whatIf, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        TextField(
          controller: _target,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            labelText: S.targetGradePercent,
          ),
        ),
        const SizedBox(height: 8),
        _WhatIfResult(result: _required(grade)),
      ],
    );
  }

  RequiredScore? _required(GradeResult grade) {
    final target = double.tryParse(_target.text.trim());
    if (target == null || target < 0 || target > 100) return null;
    return requiredScore(grade, target / 100);
  }

  Future<void> _addScore(
    BuildContext context,
    WidgetRef ref,
    List<Task> tasks,
    List<GradingCategory> categories,
  ) async {
    final graded = tasks
        .where((task) => task.type.isGraded && task.categoryId != null)
        .toList();
    if (graded.isEmpty || categories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(S.noGradesYet)),
      );
      return;
    }
    final result = await showDialog<(Task, double, double)>(
      context: context,
      builder: (context) => _ScoreEntryDialog(
        tasks: graded,
        categories: categories,
      ),
    );
    if (result == null) return;
    final (task, score, max) = result;
    await ref.read(taskRepositoryProvider).update(
      task.copyWith(
        score: score,
        maxScore: max,
        updatedAt: ref.read(clockProvider)(),
      ),
    );
  }

  Future<void> _addManualGrade(
    BuildContext context,
    WidgetRef ref,
    List<GradingCategory> categories,
  ) async {
    final result = await showDialog<(String, int, double, double)>(
      context: context,
      builder: (context) => _ManualGradeDialog(categories: categories),
    );
    if (result == null) return;

    final (title, categoryId, score, max) = result;
    final now = ref.read(clockProvider)();
    await ref.read(taskRepositoryProvider).create(
      Task(
        courseId: widget.course.id,
        title: title,
        type: TaskType.other,
        dueAt: now,
        status: TaskStatus.completed,
        categoryId: categoryId,
        score: score,
        maxScore: max,
        reminderEnabled: false,
        createdAt: now,
        updatedAt: now,
        completedAt: now,
      ),
    );
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(S.gradeSaved)));
    }
  }
}

class _ManualGradeDialog extends StatefulWidget {
  const _ManualGradeDialog({required this.categories});

  final List<GradingCategory> categories;

  @override
  State<_ManualGradeDialog> createState() => _ManualGradeDialogState();
}

class _ManualGradeDialogState extends State<_ManualGradeDialog> {
  final _title = TextEditingController();
  final _score = TextEditingController();
  final _max = TextEditingController(text: '100');
  late int _categoryId = widget.categories.first.id;

  @override
  void dispose() {
    _title.dispose();
    _score.dispose();
    _max.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(S.manualGrade),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              S.manualGradeHelp,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _title,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: S.manualGradeTitle),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              initialValue: _categoryId,
              decoration: const InputDecoration(labelText: S.gradingCategory),
              items: [
                for (final category in widget.categories)
                  DropdownMenuItem(
                    value: category.id,
                    child: Text(category.name),
                  ),
              ],
              onChanged: (value) =>
                  setState(() => _categoryId = value ?? widget.categories.first.id),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _score,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(labelText: S.taskScore),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _max,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(labelText: S.taskMaxScore),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(S.cancel),
        ),
        FilledButton(
          onPressed: () {
            final score = double.tryParse(_score.text.trim());
            final max = double.tryParse(_max.text.trim());
            final title = _title.text.trim().isEmpty
                ? S.manualGrade
                : _title.text.trim();
            if (score == null || max == null || max <= 0) return;
            Navigator.of(context).pop((title, _categoryId, score, max));
          },
          child: const Text(S.save),
        ),
      ],
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.category, required this.tasks});

  final GradingCategory category;
  final List<Task> tasks;

  @override
  Widget build(BuildContext context) {
    final items = tasks
        .where((task) => task.categoryId == category.id && task.percentage != null)
        .toList();
    final mean = items.isEmpty
        ? null
        : items.map((t) => t.percentage!).reduce((a, b) => a + b) /
              items.length;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${category.name} · ${category.weight.toStringAsFixed(1)}%'),
                if (items.isNotEmpty)
                  Text(
                    '${items.length} item(s) · ${Fmt.percent(mean! * 100)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  )
                else
                  Text(
                    S.ungraded,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
          if (mean != null)
            Text(
              Fmt.percent(mean * 100),
              style: Theme.of(context).textTheme.titleSmall,
            ),
        ],
      ),
    );
  }
}

class _WhatIfResult extends StatelessWidget {
  const _WhatIfResult({required this.result});

  final RequiredScore? result;

  @override
  Widget build(BuildContext context) {
    final result = this.result;
    final String text;
    if (result == null) {
      return const SizedBox.shrink();
    }
    switch (result) {
      case RequiredScoreWeightsInvalid():
        text = S.weightsInvalidShort;
      case RequiredScoreAlreadyAchieved():
        text = S.alreadyAchieved;
      case RequiredScoreNotReachable():
        text = S.notReachable;
      case RequiredScoreNoRemaining():
        text = '${S.noRemainingWork} ${result.met ? S.alreadyAchieved : S.notReachable}';
      case RequiredScoreNeeded():
        text = '${S.requiredScore}: ${result.percent.toStringAsFixed(1)}%';
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(text),
      ),
    );
  }
}

/// Avoids importing AppSettings directly just for its default scale.
class _RunningGradeCard extends StatelessWidget {
  const _RunningGradeCard({required this.grade, required this.scale});

  final GradeOk grade;
  final GradingScale scale;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final letter = gradeFor(grade.runningGrade, scale);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(S.runningGrade, style: theme.textTheme.labelLarge),
                  Text(
                    Fmt.percent(grade.runningGrade),
                    style: theme.textTheme.headlineMedium,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(letter.letter, style: theme.textTheme.headlineMedium),
                Text(
                  '${S.gradePoints}: ${letter.points.toStringAsFixed(2)}',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ScoreEntryDialog extends StatefulWidget {
  const _ScoreEntryDialog({required this.tasks, required this.categories});

  final List<Task> tasks;
  final List<GradingCategory> categories;

  @override
  State<_ScoreEntryDialog> createState() => _ScoreEntryDialogState();
}

class _ScoreEntryDialogState extends State<_ScoreEntryDialog> {
  late Task _task = widget.tasks.first;
  final _score = TextEditingController();
  final _max = TextEditingController();

  @override
  void dispose() {
    _score.dispose();
    _max.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(S.enterScore),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<int>(
            initialValue: _task.id,
            decoration: const InputDecoration(labelText: S.taskDetail),
            items: [
              for (final task in widget.tasks)
                DropdownMenuItem(value: task.id, child: Text(task.title)),
            ],
            onChanged: (value) {
              for (final task in widget.tasks) {
                if (task.id == value) setState(() => _task = task);
              }
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _score,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: S.taskScore),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _max,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: S.taskMaxScore),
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
            final score = double.tryParse(_score.text.trim());
            final max = double.tryParse(_max.text.trim());
            if (score == null || max == null || max <= 0) return;
            Navigator.of(context).pop((_task, score, max));
          },
          child: const Text(S.save),
        ),
      ],
    );
  }
}

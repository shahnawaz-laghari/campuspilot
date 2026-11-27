import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/grading_category.dart';
import '../../domain/models/task.dart';
import '../labels.dart';
import '../providers.dart';
import '../reminder_coordinator.dart';
import '../strings.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/empty_state.dart';
import '../widgets/form_fields.dart';

class TaskDetailScreen extends ConsumerWidget {
  const TaskDetailScreen({super.key, required this.taskId});

  final int? taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider).value;
    final id = taskId;

    if (id == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const ErrorState(message: S.errorBody),
      );
    }
    if (tasks == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    Task? task;
    for (final candidate in tasks) {
      if (candidate.id == id) {
        task = candidate;
        break;
      }
    }
    if (task == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(message: S.noMatchingTasks),
      );
    }

    return _TaskEditor(key: ValueKey(task.id), task: task);
  }
}

class _TaskEditor extends ConsumerStatefulWidget {
  const _TaskEditor({super.key, required this.task});

  final Task task;

  @override
  ConsumerState<_TaskEditor> createState() => _TaskEditorState();
}

class _TaskEditorState extends ConsumerState<_TaskEditor> {
  late TextEditingController _title;
  late TextEditingController _notes;
  late TextEditingController _effort;
  late TextEditingController _score;
  late TextEditingController _maxScore;

  late int? _courseId;
  late TaskType _type;
  late Priority _priority;
  late TaskStatus _status;
  late DateTime _dueLocal;
  late int? _categoryId;
  late bool _reminder;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final task = widget.task;
    _title = TextEditingController(text: task.title);
    _notes = TextEditingController(text: task.notes ?? '');
    _effort = TextEditingController(
      text: task.effortHours?.toString() ?? '',
    );
    _score = TextEditingController(text: task.score?.toString() ?? '');
    _maxScore = TextEditingController(text: task.maxScore?.toString() ?? '');
    _courseId = task.courseId;
    _type = task.type;
    _priority = task.priority;
    _status = task.status;
    _dueLocal = task.dueAt.toLocal();
    _categoryId = task.categoryId;
    _reminder = task.reminderEnabled;
  }

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    _effort.dispose();
    _score.dispose();
    _maxScore.dispose();
    super.dispose();
  }

  Future<void> _persist({TaskStatus? statusOverride, bool pop = false}) async {
    final task = widget.task;
    final title = _title.text.trim();
    if (title.isEmpty) {
      _showMessage(S.requiredField);
      return;
    }
    setState(() => _saving = true);
    try {
      final now = ref.read(clockProvider)();
      final status = statusOverride ?? _status;
      final updated = task.copyWith(
        title: title,
        courseId: _courseId,
        type: _type,
        dueAt: _dueLocal.toUtc(),
        priority: _priority,
        status: status,
        notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        clearNotes: _notes.text.trim().isEmpty,
        effortHours: double.tryParse(_effort.text.trim()),
        clearEffort: _effort.text.trim().isEmpty,
        categoryId: _categoryId,
        clearCategory: _categoryId == null,
        score: double.tryParse(_score.text.trim()),
        maxScore: double.tryParse(_maxScore.text.trim()),
        clearScore:
            double.tryParse(_score.text.trim()) == null ||
            double.tryParse(_maxScore.text.trim()) == null,
        reminderEnabled: _reminder,
        updatedAt: now,
        completedAt: status == TaskStatus.completed
            ? (task.completedAt ?? now)
            : null,
        clearCompletedAt: status != TaskStatus.completed,
      );
      await ref.read(taskRepositoryProvider).update(updated);
      await ref.read(reminderCoordinatorProvider).syncTask(updated);
      if (mounted) setState(() => _status = status);
      if (pop && mounted) context.pop();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _delete() async {
    final task = widget.task;
    final confirmed = await showConfirmDialog(
      context,
      title: S.deleteTaskTitle,
      body: task.title,
    );
    if (!confirmed || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final repository = ref.read(taskRepositoryProvider);
    final coordinator = ref.read(reminderCoordinatorProvider);
    await repository.delete(task.id);
    await coordinator.cancelTask(task);

    navigator.pop();
    messenger.showSnackBar(
      SnackBar(
        content: const Text(S.taskDeleted),
        duration: const Duration(seconds: 10),
        action: SnackBarAction(
          label: S.undo,
          onPressed: () async {
            await repository.restore(task);
            await coordinator.syncTask(task);
          },
        ),
      ),
    );
  }

  Future<void> _toggleComplete() async {
    final completing = _status != TaskStatus.completed;
    setState(() {
      _status = completing ? TaskStatus.completed : TaskStatus.notStarted;
    });

    if (completing &&
        widget.task.categoryId != null &&
        widget.task.score == null) {
      final shouldEnter = await _askForScore();
      if (shouldEnter == true) {
        await _promptScore();
      }
      if (!mounted) return;
    }
    await _persist(statusOverride: _status);
  }

  Future<bool?> _askForScore() {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(S.taskScore),
        content: const Text(S.enterScorePrompt),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(S.skip),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(S.enterScore),
          ),
        ],
      ),
    );
  }

  Future<void> _promptScore() async {
    final result = await showDialog<(double, double)>(
      context: context,
      builder: (context) => const _ScoreDialog(),
    );
    if (result == null) return;
    _score.text = result.$1.toString();
    _maxScore.text = result.$2.toString();
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];
    final List<GradingCategory> categories = _courseId == null
        ? const []
        : ref.watch(categoriesProvider(_courseId!)).value ??
              const <GradingCategory>[];
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(S.taskDetail),
        actions: [
          IconButton(
            onPressed: _saving ? null : () => _persist(pop: true),
            icon: const Icon(Icons.check),
            tooltip: S.save,
          ),
          IconButton(
            onPressed: _delete,
            icon: const Icon(Icons.delete_outline),
            tooltip: S.delete,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _title,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(labelText: S.taskTitle),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            initialValue: _courseId,
            decoration: const InputDecoration(labelText: S.taskCourse),
            items: [
              for (final course in courses)
                DropdownMenuItem(
                  value: course.id,
                  child: Text('${course.code} · ${course.name}'),
                ),
            ],
            onChanged: (value) => setState(() {
              _courseId = value;
              _categoryId = null;
            }),
          ),
          const SizedBox(height: 12),
          DateTimeField(
            label: S.taskDueDate,
            value: _dueLocal,
            onPicked: (value) => setState(() => _dueLocal = value),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<TaskType>(
            initialValue: _type,
            decoration: const InputDecoration(labelText: S.taskType),
            items: [
              for (final type in TaskType.values)
                DropdownMenuItem(
                  value: type,
                  child: Text(Labels.taskType(type)),
                ),
            ],
            onChanged: (value) =>
                setState(() => _type = value ?? TaskType.assignment),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<Priority>(
            initialValue: _priority,
            decoration: const InputDecoration(labelText: S.taskPriority),
            items: [
              for (final priority in Priority.values)
                DropdownMenuItem(
                  value: priority,
                  child: Text(Labels.priority(priority)),
                ),
            ],
            onChanged: (value) =>
                setState(() => _priority = value ?? Priority.medium),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<TaskStatus>(
            initialValue: _status,
            decoration: const InputDecoration(labelText: S.taskStatus),
            items: [
              for (final status in TaskStatus.values)
                DropdownMenuItem(
                  value: status,
                  child: Text(Labels.taskStatus(status)),
                ),
            ],
            onChanged: (value) =>
                setState(() => _status = value ?? TaskStatus.notStarted),
          ),
          if (_type.isGraded) ...[
            const SizedBox(height: 12),
            DropdownButtonFormField<int?>(
              initialValue: _categoryId,
              decoration: const InputDecoration(labelText: S.taskCategory),
              items: [
                const DropdownMenuItem<int?>(
                  value: null,
                  child: Text('—'),
                ),
                for (final category in categories)
                  DropdownMenuItem<int?>(
                    value: category.id,
                    child: Text(
                      '${category.name} (${category.weight.toStringAsFixed(0)}%)',
                    ),
                  ),
              ],
              onChanged: (value) => setState(() => _categoryId = value),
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
                    controller: _maxScore,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: S.taskMaxScore,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _notes,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(labelText: S.taskNotes),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _effort,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: S.taskEffort),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text(S.taskReminder),
            value: _reminder,
            onChanged: (value) => setState(() => _reminder = value),
          ),
          const SizedBox(height: 8),
          FilledButton.tonal(
            onPressed: _saving ? null : _toggleComplete,
            child: Text(
              _status == TaskStatus.completed ? S.reopen : S.markComplete,
            ),
          ),
          const SizedBox(height: 8),
          if (task.completedAt != null)
            Text(
              '${S.statusCompleted} · '
              '${task.completedAt!.toLocal()}',
              style: theme.textTheme.bodySmall,
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _saving ? null : () => _persist(pop: true),
        tooltip: S.save,
        child: const Icon(Icons.save_outlined),
      ),
    );
  }
}

class _ScoreDialog extends StatefulWidget {
  const _ScoreDialog();

  @override
  State<_ScoreDialog> createState() => _ScoreDialogState();
}

class _ScoreDialogState extends State<_ScoreDialog> {
  final _score = TextEditingController();
  final _max = TextEditingController(text: '10');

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
          TextField(
            controller: _score,
            autofocus: true,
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
            Navigator.of(context).pop((score, max));
          },
          child: const Text(S.save),
        ),
      ],
    );
  }
}

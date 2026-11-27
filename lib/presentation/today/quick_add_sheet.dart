import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/grading_category.dart';
import '../../domain/models/task.dart';
import '../../domain/services/task_validator.dart';
import '../labels.dart';
import '../providers.dart';
import '../reminder_coordinator.dart';
import '../strings.dart';
import '../widgets/form_fields.dart';

/// Opens the quick-add sheet. Saving requires only title, course and due date.
Future<void> showQuickAddSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => const QuickAddSheet(),
  );
}

class QuickAddSheet extends ConsumerStatefulWidget {
  const QuickAddSheet({super.key});

  @override
  ConsumerState<QuickAddSheet> createState() => _QuickAddSheetState();
}

class _QuickAddSheetState extends ConsumerState<QuickAddSheet> {
  final _titleController = TextEditingController();
  final _notesController = TextEditingController();
  final _effortController = TextEditingController();

  late DateTime _dueLocal;
  bool _showMore = false;
  bool _saving = false;
  bool _reminderEnabled = true;

  int? _courseId;
  TaskType _type = TaskType.assignment;
  Priority _priority = Priority.medium;
  int? _categoryId;
  ValidationResult _validation = const ValidationResult.valid();

  @override
  void initState() {
    super.initState();
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    _dueLocal = DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 23, 59);

    final courses = ref.read(coursesProvider).value ?? const <Course>[];
    final tasks = ref.read(tasksProvider).value ?? const <Task>[];
    if (tasks.isNotEmpty) {
      final recent = [...tasks]
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      _courseId = recent.first.courseId;
    }
    if (_courseId == null && courses.isNotEmpty) {
      _courseId = courses.first.id;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    _effortController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final dueUtc = _dueLocal.toUtc();
    final result = validateTask(
      TaskDraft(
        title: _titleController.text,
        courseId: _courseId,
        dueAt: dueUtc,
      ),
    );
    setState(() => _validation = result);
    if (!result.isValid || _saving) return;

    setState(() => _saving = true);
    try {
      final now = ref.read(clockProvider)();
      final effort = double.tryParse(_effortController.text.trim());
      final draft = Task(
        courseId: _courseId!,
        title: _titleController.text.trim(),
        type: _type,
        dueAt: dueUtc,
        priority: _priority,
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
        effortHours: effort,
        categoryId: _categoryId,
        reminderEnabled: _reminderEnabled,
        createdAt: now,
        updatedAt: now,
      );
      final id = await ref.read(taskRepositoryProvider).create(draft);
      final saved = draft.copyWith(id: id);
      await ref.read(reminderCoordinatorProvider).syncTask(saved);
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(S.addedToToday)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];
    if (_courseId == null && courses.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _courseId = courses.first.id);
      });
    }
    final List<GradingCategory> categories = _courseId == null
        ? const []
        : ref.watch(categoriesProvider(_courseId!)).value ??
              const <GradingCategory>[];
    final theme = Theme.of(context);
    final canSave =
        _titleController.text.trim().isNotEmpty &&
        _courseId != null &&
        !_saving;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(S.addTask, style: theme.textTheme.titleLarge),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                  tooltip: S.close,
                ),
              ],
            ),
            if (courses.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Text(
                  S.noCoursesYet,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge,
                ),
              )
            else ...[
              TextField(
                controller: _titleController,
                onChanged: (_) => setState(() {}),
                autofocus: true,
                textInputAction: TextInputAction.next,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: S.taskTitle,
                  errorText: _validation.messageFor(TaskFields.title),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                initialValue: _courseId,
                decoration: InputDecoration(
                  labelText: S.taskCourse,
                  errorText: _validation.messageFor(TaskFields.course),
                ),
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
                errorText: _validation.messageFor(TaskFields.dueAt),
                onPicked: (value) => setState(() => _dueLocal = value),
              ),
              const SizedBox(height: 4),
              InkWell(
                onTap: () => setState(() => _showMore = !_showMore),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Icon(
                        _showMore ? Icons.expand_less : Icons.expand_more,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(S.moreOptions, style: theme.textTheme.labelLarge),
                    ],
                  ),
                ),
              ),
              if (_showMore) ...[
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
                if (_type.isGraded && categories.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int?>(
                    initialValue: _categoryId,
                    decoration: const InputDecoration(
                      labelText: S.taskCategory,
                    ),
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
                ],
                const SizedBox(height: 12),
                TextField(
                  controller: _notesController,
                  maxLines: 2,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(labelText: S.taskNotes),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _effortController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: S.taskEffort,
                  ),
                ),
                const SizedBox(height: 4),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(S.taskReminder),
                  value: _reminderEnabled,
                  onChanged: (value) =>
                      setState(() => _reminderEnabled = value),
                ),
              ],
              const SizedBox(height: 16),
              FilledButton(
                onPressed: canSave ? _save : null,
                child: Text(_saving ? S.loading : S.save),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/exam.dart';
import '../../domain/models/exam_topic.dart';
import '../../domain/models/task.dart';
import '../providers.dart';
import '../reminder_coordinator.dart';
import '../strings.dart';
import '../widgets/form_fields.dart';

class ExamFormScreen extends ConsumerStatefulWidget {
  const ExamFormScreen({super.key});

  @override
  ConsumerState<ExamFormScreen> createState() => _ExamFormScreenState();
}

class _ExamFormScreenState extends ConsumerState<ExamFormScreen> {
  final _room = TextEditingController();
  final _topic = TextEditingController();

  int? _courseId;
  DateTime? _dueLocal;
  final List<String> _topics = [];
  String? _error;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final courses = ref.read(coursesProvider).value ?? const <Course>[];
    if (courses.isNotEmpty) _courseId = courses.first.id;
  }

  @override
  void dispose() {
    _room.dispose();
    _topic.dispose();
    super.dispose();
  }

  void _addTopic() {
    final title = _topic.text.trim();
    if (title.isEmpty) return;
    setState(() {
      _topics.add(title);
      _topic.clear();
    });
  }

  Future<void> _save() async {
    final courseId = _courseId;
    final dueLocal = _dueLocal;
    if (courseId == null || dueLocal == null) {
      setState(() => _error = S.requiredField);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });

    final now = ref.read(clockProvider)();
    final dueUtc = ref.read(toUtcProvider)(dueLocal);
    final course = ref
        .read(coursesByIdProvider)[courseId];
    try {
      final task = Task(
        courseId: courseId,
        title: '${S.typeExam}${course == null ? '' : ' · ${course.code}'}',
        type: TaskType.exam,
        dueAt: dueUtc,
        createdAt: now,
        updatedAt: now,
      );
      final taskId = await ref.read(taskRepositoryProvider).create(task);
      // Exam tasks are tasks too: keep their reminders in sync.
      await ref
          .read(reminderCoordinatorProvider)
          .syncTask(task.copyWith(id: taskId));
      final examId = await ref.read(examRepositoryProvider).create(
        Exam(
          courseId: courseId,
          taskId: taskId,
          dueAt: dueUtc,
          room: _room.text.trim().isEmpty ? null : _room.text.trim(),
        ),
      );
      for (final title in _topics) {
        await ref.read(examRepositoryProvider).addTopic(
          ExamTopic(examId: examId, title: title),
        );
      }
      if (!mounted) return;
      context.pop();
    } on Object {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(S.saveFailed)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(S.addExam),
        actions: [
          IconButton(
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.check),
            tooltip: S.save,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<int>(
            initialValue: _courseId,
            isExpanded: true,
            decoration: const InputDecoration(labelText: S.taskCourse),
            items: [
              for (final course in courses)
                DropdownMenuItem(
                  value: course.id,
                  child: Text(
                    '${course.code} · ${course.name}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (value) => setState(() => _courseId = value),
          ),
          const SizedBox(height: 12),
          DateTimeField(
            label: S.taskDueDate,
            value: _dueLocal,
            onPicked: (value) => setState(() => _dueLocal = value),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _room,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(labelText: S.examRoom),
          ),
          const SizedBox(height: 12),
          Text(S.examTopics, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _topic,
                  textCapitalization: TextCapitalization.sentences,
                  onSubmitted: (_) => _addTopic(),
                  decoration: const InputDecoration(labelText: S.topicTitle),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                onPressed: _addTopic,
                icon: const Icon(Icons.add),
                tooltip: S.addTopic,
                style: IconButton.styleFrom(
                  minimumSize: const Size(48, 48),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final topic in _topics)
            Card(
              margin: const EdgeInsets.symmetric(vertical: 2),
              child: ListTile(
                dense: true,
                title: Text(topic),
                trailing: IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: S.delete,
                  onPressed: () => setState(() => _topics.remove(topic)),
                ),
              ),
            ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                _error!,
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            S.examCreatesTask,
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? S.loading : S.save),
          ),
        ],
      ),
    );
  }
}

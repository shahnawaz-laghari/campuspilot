import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/exam.dart';
import '../../domain/models/exam_topic.dart';
import '../../domain/services/local_date.dart';
import '../format.dart';
import '../providers.dart';
import '../reminder_coordinator.dart';
import '../strings.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/empty_state.dart';

class ExamDetailScreen extends ConsumerWidget {
  const ExamDetailScreen({super.key, required this.examId});

  final int examId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exams = ref.watch(examsProvider).value ?? const <Exam>[];
    Exam? exam;
    for (final candidate in exams) {
      if (candidate.id == examId) {
        exam = candidate;
        break;
      }
    }
    if (exam == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(message: S.noExamsYet),
      );
    }

    final course = ref.watch(coursesByIdProvider)[exam.courseId];
    final topics =
        ref.watch(examTopicsProvider(examId)).value ?? const <ExamTopic>[];
    final nowLocal = ref.watch(toLocalProvider)(ref.watch(clockProvider)());
    final dueLocal = ref.watch(toLocalProvider)(exam.dueAt);
    final days = daysBetweenLocal(
      localDateOf(nowLocal),
      localDateOf(dueLocal),
    );
    final done = topics.where((topic) => topic.done).length;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(course == null ? S.examsTitle : course.code),
        actions: [
          IconButton(
            onPressed: () async {
              final confirmed = await showConfirmDialog(
                context,
                title: S.deleteExamTitle,
                body: S.deleteExamBody,
              );
              if (!confirmed) return;
              try {
                final current = exam!;
                final task = await ref
                    .read(taskRepositoryProvider)
                    .getById(current.taskId);
                if (task != null) {
                  await ref
                      .read(reminderCoordinatorProvider)
                      .cancelTask(task);
                  await ref.read(taskRepositoryProvider).delete(task.id);
                }
                await ref.read(examRepositoryProvider).delete(current.id);
                if (context.mounted) context.pop();
              } on Object {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text(S.deleteFailed)),
                );
              }
            },
            icon: const Icon(Icons.delete_outline),
            tooltip: S.delete,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course == null
                        ? S.examsTitle
                        : '${course.code} - ${course.name}',
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  InfoRow(label: S.taskDueDate, value: Fmt.dateTime(dueLocal)),
                  InfoRow(
                    label: S.examRoom,
                    value: exam.room ?? '-',
                  ),
                  InfoRow(
                    label: S.countdownLabel,
                    value: days < 0
                        ? S.examPast
                        : days == 0
                        ? S.today
                        : days == 1
                        ? S.tomorrow
                        : '$days ${S.daysToGo}',
                  ),
                  InfoRow(
                    label: S.revision,
                    value: topics.isEmpty
                        ? '-'
                        : '${((done / topics.length) * 100).toStringAsFixed(0)}%'
                              ' ($done/${topics.length})',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(S.examTopics, style: theme.textTheme.titleMedium),
              const Spacer(),
              TextButton.icon(
                onPressed: () => _addTopic(context, ref),
                icon: const Icon(Icons.add),
                label: const Text(S.addTopic),
              ),
            ],
          ),
          if (topics.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: EmptyState(
                message: S.addTopic,
                icon: Icons.checklist_outlined,
              ),
            )
          else
            for (final topic in topics)
              CheckboxListTile(
                value: topic.done,
                title: Text(topic.title),
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (value) async {
                  await ref.read(examRepositoryProvider).updateTopic(
                    topic.copyWith(done: value ?? false),
                  );
                },
                secondary: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: S.delete,
                  onPressed: () async {
                    await ref.read(examRepositoryProvider).deleteTopic(topic.id);
                  },
                ),
              ),
        ],
      ),
    );
  }

  Future<void> _addTopic(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    final title = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(S.addTopic),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(labelText: S.topicTitle),
          onSubmitted: (value) => Navigator.of(context).pop(value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(S.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: const Text(S.save),
          ),
        ],
      ),
    );
    final trimmed = title?.trim();
    if (trimmed == null || trimmed.isEmpty) return;
    await ref
        .read(examRepositoryProvider)
        .addTopic(ExamTopic(examId: examId, title: trimmed));
  }
}

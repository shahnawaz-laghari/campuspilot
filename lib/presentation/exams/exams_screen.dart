import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/models/exam.dart';
import '../../domain/models/exam_topic.dart';
import '../../domain/services/local_date.dart';
import '../format.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';

class ExamsScreen extends ConsumerWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exams = ref.watch(examsProvider).value ?? const <Exam>[];
    final coursesById = ref.watch(coursesByIdProvider);
    final nowLocal = ref.watch(toLocalProvider)(ref.watch(clockProvider)());
    final theme = Theme.of(context);

    final sorted = [...exams]
      ..sort((a, b) => a.dueAt.compareTo(b.dueAt));

    return Scaffold(
      appBar: AppBar(title: const Text(S.examsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/exams/new'),
        icon: const Icon(Icons.add),
        label: const Text(S.addExam),
      ),
      body: sorted.isEmpty
          ? const EmptyState(message: S.noExamsYet, icon: Icons.school_outlined)
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 96),
              itemCount: sorted.length,
              itemBuilder: (context, index) {
                final exam = sorted[index];
                final course = coursesById[exam.courseId];
                final topics =
                    ref.watch(examTopicsProvider(exam.id)).value ??
                    const <ExamTopic>[];
                final done = topics.where((topic) => topic.done).length;
                final dueLocal = ref.watch(toLocalProvider)(exam.dueAt);
                final days = daysBetweenLocal(
                  localDateOf(nowLocal),
                  localDateOf(dueLocal),
                );

                return Card(
                  child: ListTile(
                    onTap: () => context.push('/exams/${exam.id}'),
                    leading: Icon(
                      Icons.school_outlined,
                      color: theme.colorScheme.primary,
                    ),
                    title: Text(
                      course == null
                          ? S.examTopics
                          : '${course.code} · ${course.name}',
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(Fmt.dateTime(dueLocal)),
                        if (topics.isNotEmpty)
                          Text(
                            '${S.examTopics}: '
                            '${((done / topics.length) * 100).toStringAsFixed(0)}%',
                            style: theme.textTheme.bodySmall,
                          ),
                      ],
                    ),
                    trailing: Text(
                      days < 0
                          ? S.examPast
                          : days == 0
                          ? S.today
                          : days == 1
                          ? S.tomorrow
                          : '$days ${S.daysToGo}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: days < 0
                            ? theme.colorScheme.onSurfaceVariant
                            : theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

/// Course lookup helper kept for the form.
Course? courseFor(WidgetRef ref, int id) => ref.watch(coursesByIdProvider)[id];

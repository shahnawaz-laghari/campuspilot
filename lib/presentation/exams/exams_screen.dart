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
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final sorted = [...exams]..sort((a, b) => a.dueAt.compareTo(b.dueAt));

    return Scaffold(
      appBar: AppBar(title: const Text(S.examsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/exams/new'),
        icon: const Icon(Icons.add_rounded),
        label: const Text(S.addExam),
      ),
      body: sorted.isEmpty
          ? const EmptyState(message: S.noExamsYet, icon: Icons.school_rounded)
          : ListView.builder(
              padding: const EdgeInsets.only(
                left: 12,
                right: 12,
                top: 8,
                bottom: 100,
              ),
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
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  elevation: 0,
                  color: scheme.surface,
                  surfaceTintColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: scheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: days <= 3 && days >= 0
                            ? scheme.errorContainer
                            : scheme.primaryContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.school_rounded,
                        color: days <= 3 && days >= 0
                            ? scheme.onErrorContainer
                            : scheme.onPrimaryContainer,
                      ),
                    ),
                    title: Text(
                      course == null
                          ? S.examTopics
                          : '${course.code} - ${course.name}',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            Fmt.dateTime(dueLocal),
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          if (topics.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: LinearProgressIndicator(
                                      value: done / topics.length,
                                      backgroundColor:
                                          scheme.surfaceContainerHighest,
                                      color: scheme.primary,
                                      minHeight: 6,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  '${((done / topics.length) * 100).toStringAsFixed(0)}%',
                                  style: textTheme.labelSmall?.copyWith(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: days < 0
                            ? scheme.surfaceContainerHighest
                            : days <= 3
                            ? scheme.errorContainer
                            : scheme.primaryContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        days < 0
                            ? S.examPast
                            : days == 0
                            ? S.today
                            : days == 1
                            ? S.tomorrow
                            : '$days ${S.daysToGo}',
                        style: textTheme.labelMedium?.copyWith(
                          color: days < 0
                              ? scheme.onSurfaceVariant
                              : days <= 3
                              ? scheme.onErrorContainer
                              : scheme.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    onTap: () => context.push('/exams/${exam.id}'),
                  ),
                );
              },
            ),
    );
  }
}

/// Course lookup helper kept for the form.
Course? courseFor(WidgetRef ref, int id) => ref.watch(coursesByIdProvider)[id];

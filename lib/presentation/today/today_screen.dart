import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/task.dart';
import '../../domain/services/overdue_checker.dart';
import '../format.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_tile.dart';
import 'quick_add_sheet.dart';

class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen> {
  bool _bannerDismissed = false;

  @override
  Widget build(BuildContext context) {
    final groups = ref.watch(todayGroupsProvider);
    final workloads = ref.watch(workloadWarningProvider);
    final permission = ref.watch(notificationPermissionProvider).value ?? true;
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];
    final tasks = ref.watch(tasksProvider).value ?? const <Task>[];
    final toLocal = ref.watch(toLocalProvider);
    final now = ref.watch(clockProvider)();
    final coursesById = ref.watch(coursesByIdProvider);

    final showBanner = !permission && !_bannerDismissed;
    final hasAnything = tasks.any((t) => t.status != TaskStatus.completed);

    return Scaffold(
      appBar: AppBar(title: const Text(S.todayTitle), elevation: 0),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showQuickAddSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text(S.quickAdd),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          _TodayHeader(now: toLocal(now)),
          if (showBanner)
            _PermissionBanner(
              onDismiss: () => setState(() => _bannerDismissed = true),
              onEnable: () async {
                await ref.read(reminderSchedulerProvider).requestPermission();
                ref.invalidate(notificationPermissionProvider);
              },
            ),
          if (workloads != null)
            _WorkloadCard(tasks: workloads, coursesById: coursesById),
          if (courses.isEmpty && tasks.isEmpty)
            const EmptyState(
              message: S.noCoursesYet,
              icon: Icons.menu_book_outlined,
            )
          else if (!hasAnything)
            const EmptyState(
              message: S.noTasksYet,
              icon: Icons.task_alt_outlined,
            )
          else ...[
            _TaskGroup(
              title: S.groupOverdue,
              tasks: groups.overdue,
              emptyMessage: S.nothingOverdue,
              showEmpty: false,
              coursesById: coursesById,
              now: now,
              toLocal: toLocal,
            ),
            _TaskGroup(
              title: S.groupDueToday,
              tasks: groups.dueToday,
              emptyMessage: S.nothingDueToday,
              coursesById: coursesById,
              now: now,
              toLocal: toLocal,
            ),
            _TaskGroup(
              title: S.groupNext7Days,
              tasks: groups.next7Days,
              emptyMessage: S.nothingNext7,
              coursesById: coursesById,
              now: now,
              toLocal: toLocal,
            ),
          ],
          if (!permission) const _UpcomingRemindersList(),
        ],
      ),
    );
  }
}

class _TodayHeader extends StatelessWidget {
  const _TodayHeader({required this.now});

  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              scheme.primaryContainer,
              scheme.primaryContainer.withValues(alpha: 0.7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: scheme.onPrimaryContainer.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.today_rounded,
                color: scheme.onPrimaryContainer,
                size: 26,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Fmt.date(now),
                    style: textTheme.titleLarge?.copyWith(
                      color: scheme.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    S.todaySubtitle,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onPrimaryContainer.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title, {this.count = 0});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 18,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              count > 0 ? '$title ($count)' : title,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskGroup extends StatelessWidget {
  const _TaskGroup({
    required this.title,
    required this.tasks,
    required this.emptyMessage,
    required this.coursesById,
    required this.now,
    required this.toLocal,
    this.showEmpty = false,
  });

  final String title;
  final List<Task> tasks;
  final String emptyMessage;
  final bool showEmpty;
  final Map<int, Course> coursesById;
  final DateTime now;
  final DateTime Function(DateTime) toLocal;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty && !showEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(title, count: tasks.length),
        if (tasks.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Text(
              emptyMessage,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              children: [
                for (final task in tasks)
                  TaskTile(
                    task: task,
                    dueLocal: toLocal(task.dueAt),
                    overdue: isOverdue(task, now),
                    course: coursesById[task.courseId],
                    onTap: () => context.push('/tasks/${task.id}'),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _PermissionBanner extends StatelessWidget {
  const _PermissionBanner({required this.onDismiss, required this.onEnable});

  final VoidCallback onDismiss;
  final VoidCallback onEnable;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: scheme.tertiaryContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.notifications_off_outlined,
                  color: scheme.onTertiaryContainer,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    S.notificationsOffTitle,
                    style: textTheme.titleMedium?.copyWith(
                      color: scheme.onTertiaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onDismiss,
                  icon: const Icon(Icons.close_rounded),
                  iconSize: 20,
                  tooltip: S.dismiss,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 44),
              child: Text(
                S.notificationsOffBody,
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onTertiaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.only(left: 44),
              child: FilledButton.tonal(
                onPressed: onEnable,
                child: const Text(S.onboardingTitle3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkloadCard extends StatelessWidget {
  const _WorkloadCard({required this.tasks, required this.coursesById});

  final List<Task> tasks;
  final Map<int, Course> coursesById;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: scheme.secondaryContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.local_fire_department_rounded,
                  color: scheme.onSecondaryContainer,
                ),
                const SizedBox(width: 12),
                Text(
                  S.workloadTitle,
                  style: textTheme.titleMedium?.copyWith(
                    color: scheme.onSecondaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              S.workloadBody,
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 12),
            for (final task in tasks)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 6,
                      color: scheme.onSecondaryContainer,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${task.title}'
                        '${coursesById[task.courseId] == null ? '' : ' (${coursesById[task.courseId]!.code})'}',
                        style: textTheme.bodyMedium?.copyWith(
                          color: scheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _UpcomingRemindersList extends ConsumerWidget {
  const _UpcomingRemindersList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminders = ref.watch(upcomingRemindersProvider);
    final toLocal = ref.watch(toLocalProvider);
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(S.upcomingReminders),
        if (reminders.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Text(
              S.noUpcomingReminders,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              children: [
                for (final plan in reminders)
                  Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.alarm_rounded,
                          color: scheme.onPrimaryContainer,
                          size: 20,
                        ),
                      ),
                      title: Text(plan.body),
                      subtitle: Text(Fmt.dateTime(toLocal(plan.fireAtUtc))),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

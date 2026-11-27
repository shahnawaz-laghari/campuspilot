import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/task.dart';
import '../../domain/services/attendance_calculator.dart';
import '../../domain/services/overdue_checker.dart';
import '../attendance_actions.dart';
import '../format.dart';
import '../labels.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';
import '../widgets/status_chip.dart';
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
    final sessions = ref.watch(todaySessionsProvider);
    final workloads = ref.watch(workloadWarningProvider);
    final permission = ref.watch(notificationPermissionProvider).value ?? true;
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];
    final tasks = ref.watch(tasksProvider).value ?? const <Task>[];
    final toLocal = ref.watch(toLocalProvider);
    final now = ref.watch(clockProvider)();
    final coursesById = ref.watch(coursesByIdProvider);

    final showBanner = !permission && !_bannerDismissed;
    final hasAnything =
        tasks.any((t) => t.status != TaskStatus.completed) ||
        sessions.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text(S.todayTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showQuickAddSheet(context),
        icon: const Icon(Icons.add),
        label: const Text(S.quickAdd),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 96),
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
          if (sessions.isNotEmpty) ...[
            const _SectionHeader(S.todayClasses),
            for (final session in sessions)
              _SessionCard(
                session: session,
                onMark: (status) => ref
                    .read(attendanceActionsProvider)
                    .mark(
                      courseId: session.course.id,
                      classSlotId: session.slot.id,
                      date: session.date,
                      status: status,
                    ),
              ),
          ],
          if (courses.isNotEmpty) _AttendanceOverview(courses: courses),
          if (courses.isEmpty && tasks.isEmpty && sessions.isEmpty)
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Card(
        color: scheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: scheme.onPrimaryContainer.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.today_rounded,
                  color: scheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Fmt.date(now),
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      S.todaySubtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: scheme.onPrimaryContainer.withValues(
                          alpha: 0.80,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 6),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 16,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                letterSpacing: 0.4,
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
        _SectionHeader('$title (${tasks.length})'),
        if (tasks.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              emptyMessage,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          )
        else
          for (final task in tasks)
            TaskTile(
              task: task,
              dueLocal: toLocal(task.dueAt),
              overdue: isOverdue(task, now),
              course: coursesById[task.courseId],
              onTap: () => context.push('/tasks/${task.id}'),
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
    return Card(
      color: scheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.notifications_off_outlined, color: scheme.onTertiaryContainer),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    S.notificationsOffTitle,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                IconButton(
                  onPressed: onDismiss,
                  icon: const Icon(Icons.close),
                  tooltip: S.dismiss,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 32),
              child: Text(S.notificationsOffBody),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 32, top: 8),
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
    return Card(
      color: scheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.local_fire_department_outlined),
                const SizedBox(width: 8),
                Text(
                  S.workloadTitle,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(S.workloadBody),
            const SizedBox(height: 4),
            for (final task in tasks)
              Text(
                '• ${task.title}'
                '${coursesById[task.courseId] == null ? '' : ' (${coursesById[task.courseId]!.code})'}',
              ),
          ],
        ),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({required this.session, required this.onMark});

  final TodaySession session;
  final ValueChanged<AttendanceStatus> onMark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final record = session.record;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${session.course.code} · ${session.course.name}',
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                if (session.isCancelled)
                  Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: Text(
                      S.cancelled,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                  )
                else if (record != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: Text(
                      Labels.attendanceStatus(record.status),
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              '${Fmt.minutes(session.startMinutes)}–${Fmt.minutes(session.endMinutes)}'
              '${session.displayRoom == null ? '' : ' · ${session.displayRoom}'}'
              ' · ${Labels.classType(session.slot.type)}',
              style: theme.textTheme.bodySmall,
            ),
            if (session.isCancelled)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  S.cancelled,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _MarkButton(
                      label: S.attended,
                      icon: Icons.check,
                      selected: record?.status == AttendanceStatus.attended,
                      onPressed: () => onMark(AttendanceStatus.attended),
                    ),
                    _MarkButton(
                      label: S.absent,
                      icon: Icons.close,
                      selected: record?.status == AttendanceStatus.absent,
                      onPressed: () => onMark(AttendanceStatus.absent),
                    ),
                    _MarkButton(
                      label: S.cancelled,
                      icon: Icons.block,
                      selected: record?.status == AttendanceStatus.cancelled,
                      onPressed: () => onMark(AttendanceStatus.cancelled),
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

class _MarkButton extends StatelessWidget {
  const _MarkButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final style = selected
        ? FilledButton.styleFrom(
            minimumSize: const Size(48, 48),
            padding: const EdgeInsets.symmetric(horizontal: 12),
          )
        : OutlinedButton.styleFrom(
            minimumSize: const Size(48, 48),
            padding: const EdgeInsets.symmetric(horizontal: 12),
          );
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [Icon(icon, size: 18), const SizedBox(width: 6), Text(label)],
    );
    return selected
        ? FilledButton(onPressed: onPressed, style: style, child: child)
        : OutlinedButton(onPressed: onPressed, style: style, child: child);
  }
}

class _AttendanceOverview extends ConsumerWidget {
  const _AttendanceOverview({required this.courses});

  final List<Course> courses;

  static const _order = {
    AttendanceLabel.shortage: 0,
    AttendanceLabel.warning: 1,
    AttendanceLabel.noData: 2,
    AttendanceLabel.safe: 3,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rows = <(Course, AttendanceSummary)>[];
    for (final course in courses.where((c) => !c.archived)) {
      rows.add((course, ref.watch(attendanceSummaryProvider(course.id))));
    }
    rows.sort(
      (a, b) => (_order[a.$2.label] ?? 9).compareTo(_order[b.$2.label] ?? 9),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(S.attendanceOverview),
        Card(
          child: Column(
            children: [
              for (final (course, summary) in rows)
                ListTile(
                  dense: true,
                  onTap: () => context.push('/courses/${course.id}'),
                  title: Text(course.code),
                  subtitle: Text(
                    '${Fmt.percent(summary.percentage)} · '
                    '${S.absencesLeft}: ${summary.allowedAbsences}',
                  ),
                  trailing: StatusChip.attendance(
                    label: summary.label,
                    dense: true,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _UpcomingRemindersList extends ConsumerWidget {
  const _UpcomingRemindersList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminders = ref.watch(upcomingRemindersProvider);
    final toLocal = ref.watch(toLocalProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(S.upcomingReminders),
        if (reminders.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(S.noUpcomingReminders),
          )
        else
          for (final plan in reminders)
            ListTile(
              dense: true,
              leading: const Icon(Icons.alarm),
              title: Text(plan.body),
              subtitle: Text(Fmt.dateTime(toLocal(plan.fireAtUtc))),
            ),
      ],
    );
  }
}

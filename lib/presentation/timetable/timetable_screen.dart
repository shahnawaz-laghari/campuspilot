import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/class_slot.dart';
import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/services/local_date.dart';
import '../attendance_actions.dart';
import '../format.dart';
import '../labels.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';
import 'campus_update_sheet.dart';
import 'class_slot_dialog.dart';

class TimetableScreen extends ConsumerStatefulWidget {
  const TimetableScreen({super.key});

  @override
  ConsumerState<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends ConsumerState<TimetableScreen> {
  bool _weekView = false;
  DateTime _selected = DateTime.now();

  List<TodaySession> _sessionsFor(DateTime date, WidgetRef ref) {
    final courses = ref.watch(coursesByIdProvider);
    final slots = ref.watch(classSlotsProvider).value ?? const <ClassSlot>[];
    final updates = ref.watch(campusUpdatesProvider).value ?? const [];
    final records = ref.watch(attendanceRecordsProvider).value ?? const [];
    final dateString = encodeLocalDate(date);

    final list = <TodaySession>[];
    for (final slot in slots) {
      if (slot.weekday != date.weekday) continue;
      final course = courses[slot.courseId];
      if (course == null) continue;

      final matchingUpdates = updates
          .where((u) => u.classSlotId == slot.id && u.date == dateString)
          .toList();
      final matchingRecords = records
          .where((r) => r.classSlotId == slot.id && r.date == dateString)
          .toList();

      list.add(
        TodaySession(
          slot: slot,
          course: course,
          date: dateString,
          update: matchingUpdates.isEmpty ? null : matchingUpdates.first,
          record: matchingRecords.isEmpty ? null : matchingRecords.first,
        ),
      );
    }
    list.sort((a, b) => a.startMinutes.compareTo(b.startMinutes));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];
    final nowLocal = ref.watch(toLocalProvider)(ref.watch(clockProvider)());
    final nowMinutes = nowLocal.hour * 60 + nowLocal.minute;
    final isToday = localDateOf(_selected).difference(
          localDateOf(nowLocal),
        ).inDays ==
        0;

    // Monday of the week containing the selected date.
    final weekStart = localDateOf(
      _selected,
    ).subtract(Duration(days: _selected.weekday - 1));

    return Scaffold(
      appBar: AppBar(
        title: const Text(S.timetableTitle),
        actions: [
          IconButton(
            onPressed: courses.isEmpty
                ? null
                : () async {
                    final id = await showClassSlotDialog(context);
                    if (id != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text(S.addClass)),
                      );
                    }
                  },
            icon: const Icon(Icons.add),
            tooltip: S.addClass,
          ),
        ],
      ),
      floatingActionButton: courses.isEmpty
          ? null
          : FloatingActionButton(
              onPressed: () => showClassSlotDialog(context),
              tooltip: S.addClass,
              child: const Icon(Icons.add),
            ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text(S.day)),
                ButtonSegment(value: true, label: Text(S.week)),
              ],
              selected: {_weekView},
              onSelectionChanged: (value) =>
                  setState(() => _weekView = value.first),
            ),
          ),
          if (_weekView)
            Expanded(child: _weekList(weekStart, nowMinutes, nowLocal))
          else
            Expanded(child: _dayList(nowMinutes, isToday)),
        ],
      ),
    );
  }

  Widget _dayList(int nowMinutes, bool isToday) {
    final sessions = _sessionsFor(_selected, ref);
    final next = isToday
        ? sessions
              .where((s) => !s.isCancelled && s.startMinutes >= nowMinutes)
              .firstOrNull
        : null;

    return Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => setState(
                () => _selected = _selected.subtract(const Duration(days: 1)),
              ),
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Text(
                Fmt.date(_selected),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            IconButton(
              onPressed: () => setState(
                () => _selected = _selected.add(const Duration(days: 1)),
              ),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        Expanded(
          child: sessions.isEmpty
              ? const EmptyState(
                  message: S.noClassesForDay,
                  icon: Icons.event_available_outlined,
                )
              : ListView(
                  padding: const EdgeInsets.only(bottom: 96),
                  children: [
                    for (final session in sessions)
                      _SessionCard(
                        session: session,
                        isNext: identical(session, next),
                      ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _weekList(DateTime weekStart, int nowMinutes, DateTime nowLocal) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: [
        for (var day = 0; day < 7; day++)
          Builder(
            builder: (context) {
              final date = weekStart.add(Duration(days: day));
              final sessions = _sessionsFor(date, ref);
              if (sessions.isEmpty) return const SizedBox.shrink();
              final isToday = localDateOf(date) == localDateOf(nowLocal);
              final next = isToday
                  ? sessions
                        .where(
                          (s) => !s.isCancelled && s.startMinutes >= nowMinutes,
                        )
                        .firstOrNull
                  : null;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Text(
                      Fmt.day(date),
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  for (final session in sessions)
                    _SessionCard(
                      session: session,
                      isNext: identical(session, next),
                    ),
                ],
              );
            },
          ),
      ],
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({required this.session, required this.isNext});

  final TodaySession session;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      shape: isNext
          ? RoundedRectangleBorder(
              side: BorderSide(color: theme.colorScheme.primary, width: 2),
              borderRadius: BorderRadius.circular(12),
            )
          : null,
      child: ListTile(
        onTap: () => showSessionActions(context, session),
        title: Text('${session.course.code} · ${session.course.name}'),
        subtitle: Text(
          '${Fmt.minutes(session.startMinutes)}–'
          '${Fmt.minutes(session.endMinutes)}'
          '${session.displayRoom == null ? '' : ' · ${session.displayRoom}'}'
          ' · ${Labels.classType(session.slot.type)}'
          '${session.update == null ? '' : ' · ${Labels.campusUpdateKind(session.update!.kind)}'}',
        ),
        leading: isNext
            ? Icon(Icons.play_circle_outline, color: theme.colorScheme.primary)
            : const Icon(Icons.class_outlined),
        trailing: isNext
            ? Text(S.nextClass, style: theme.textTheme.labelSmall)
            : session.record == null
            ? null
            : Text(
                Labels.attendanceStatus(session.record!.status),
                style: theme.textTheme.labelSmall,
              ),
      ),
    );
  }
}

Future<void> showSessionActions(
  BuildContext context,
  TodaySession session,
) async {
  await showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    builder: (context) => _SessionActionsSheet(session: session),
  );
}

class _SessionActionsSheet extends ConsumerWidget {
  const _SessionActionsSheet({required this.session});

  final TodaySession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final record = session.record;

    Future<void> mark(AttendanceStatus status) async {
      await ref
          .read(attendanceActionsProvider)
          .mark(
            courseId: session.course.id,
            classSlotId: session.slot.id,
            date: session.date,
            status: status,
          );
      if (context.mounted) Navigator.of(context).pop();
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${session.course.code} · ${session.course.name}',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            '${Fmt.minutes(session.startMinutes)}–'
            '${Fmt.minutes(session.endMinutes)} · ${session.date}',
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final status in [
                AttendanceStatus.attended,
                AttendanceStatus.absent,
                AttendanceStatus.cancelled,
                AttendanceStatus.excused,
              ])
                FilledButton.tonal(
                  onPressed: () => mark(status),
                  style: record?.status == status
                      ? FilledButton.styleFrom()
                      : null,
                  child: Text(Labels.attendanceStatus(status)),
                ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () async {
              Navigator.of(context).pop();
              await showCampusUpdateSheet(context, session);
            },
            icon: const Icon(Icons.campaign_outlined),
            label: const Text(S.campusUpdate),
          ),
        ],
      ),
    );
  }
}

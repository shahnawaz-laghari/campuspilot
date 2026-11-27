import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/attendance_record.dart';
import '../../domain/models/class_slot.dart';
import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../../domain/services/local_date.dart';
import '../../domain/services/session_generator.dart';
import '../attendance_actions.dart';
import '../format.dart';
import '../labels.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/empty_state.dart';
import '../widgets/form_fields.dart';
import '../widgets/status_chip.dart';

class AttendanceTab extends ConsumerWidget {
  const AttendanceTab({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(attendanceSummaryProvider(course.id));
    final slots =
        (ref.watch(classSlotsProvider).value ?? const <ClassSlot>[])
            .where((slot) => slot.courseId == course.id)
            .toList();
    final records =
        ref.watch(attendanceRecordsProvider).value ??
        const <AttendanceRecord>[];
    final semester = ref.watch(activeSemesterProvider).value;
    final nowLocal = ref.watch(toLocalProvider)(ref.watch(clockProvider)());
    final theme = Theme.of(context);

    final sessions = <ClassSession>[];
    if (semester != null) {
      for (final slot in slots) {
        sessions.addAll(
          generateSessions(slot, semester.startDate.toLocal(), nowLocal),
        );
      }
    }
    sessions.sort((a, b) {
      final byDate = b.date.compareTo(a.date);
      if (byDate != 0) return byDate;
      return a.slot.startMinutes.compareTo(b.slot.startMinutes);
    });
    final visible = sessions.take(40).toList();

    final manualSlotIds = slots
        .where((slot) => slot.weekday == 0)
        .map((slot) => slot.id)
        .toSet();
    final manualRecords = records
        .where((record) => manualSlotIds.contains(record.classSlotId))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    AttendanceRecord? recordFor(ClassSession session) {
      final date = encodeLocalDate(session.date);
      for (final record in records) {
        if (record.classSlotId == session.slot.id && record.date == date) {
          return record;
        }
      }
      return null;
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.attendancePercent,
                            style: theme.textTheme.labelLarge,
                          ),
                          Text(
                            Fmt.percent(summary.percentage),
                            style: theme.textTheme.headlineMedium,
                          ),
                        ],
                      ),
                    ),
                    StatusChip.attendance(label: summary.label),
                  ],
                ),
                const SizedBox(height: 8),
                InfoRow(label: S.sessionsHeld, value: '${summary.held}'),
                InfoRow(
                  label: S.sessionsAttended,
                  value: '${summary.attended}',
                ),
                InfoRow(
                  label: S.absencesLeft,
                  value: '${summary.allowedAbsences}',
                ),
                InfoRow(
                  label: S.attendanceThreshold,
                  value:
                      '${(course.attendanceThreshold * 100).toStringAsFixed(0)}%',
                ),
              ],
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => context.go('/timetable'),
                icon: const Icon(Icons.calendar_month_outlined),
                label: const Text(S.timetableTitle),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.tonalIcon(
                onPressed: () => _addManual(context, ref),
                icon: const Icon(Icons.edit_outlined),
                label: const Text(S.fromLms),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(S.manualEntries, style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        if (manualRecords.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              S.noManualEntries,
              style: theme.textTheme.bodySmall,
            ),
          )
        else
          for (final record in manualRecords)
            ListTile(
              dense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 4),
              title: Text(Fmt.date(DateTime.parse(record.date))),
              subtitle: Text(Labels.attendanceStatus(record.status)),
              trailing: IconButton(
                onPressed: () => _deleteManual(context, ref, record),
                icon: const Icon(Icons.delete_outline),
                tooltip: S.delete,
              ),
            ),
        const SizedBox(height: 16),
        Text(S.sessionHistory, style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        if (visible.isEmpty)
          const EmptyState(message: S.noSessionsYet, icon: Icons.event_busy)
        else
          for (final session in visible)
            _SessionRow(
              session: session,
              record: recordFor(session),
              onMark: (status) => ref
                  .read(attendanceActionsProvider)
                  .mark(
                    courseId: course.id,
                    classSlotId: session.slot.id,
                    date: encodeLocalDate(session.date),
                    status: status,
                  ),
            ),
      ],
    );
  }

  Future<void> _addManual(BuildContext context, WidgetRef ref) async {
    DateTime chosen = ref.read(toLocalProvider)(ref.read(clockProvider)());
    AttendanceStatus status = AttendanceStatus.attended;

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text(S.manualAttendance),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.manualAttendanceHelp,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                DateField(
                  label: S.campusUpdateDate,
                  value: chosen,
                  onPicked: (value) => setState(() => chosen = value),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<AttendanceStatus>(
                  initialValue: status,
                  decoration: const InputDecoration(labelText: S.taskStatus),
                  items: [
                    for (final value in AttendanceStatus.values)
                      DropdownMenuItem(
                        value: value,
                        child: Text(Labels.attendanceStatus(value)),
                      ),
                  ],
                  onChanged: (value) => setState(
                    () => status = value ?? AttendanceStatus.attended,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text(S.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text(S.save),
            ),
          ],
        ),
      ),
    );

    if (saved != true || !context.mounted) return;
    await ref.read(attendanceActionsProvider).addManual(
      courseId: course.id,
      date: encodeLocalDate(chosen),
      status: status,
    );
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text(S.attendanceSaved)));
  }

  Future<void> _deleteManual(
    BuildContext context,
    WidgetRef ref,
    AttendanceRecord record,
  ) async {
    final confirmed = await showConfirmDialog(
      context,
      title: S.delete,
      body: '${Fmt.date(DateTime.parse(record.date))} · '
          '${Labels.attendanceStatus(record.status)}',
    );
    if (!confirmed) return;
    await ref.read(attendanceRepositoryProvider).delete(record.id);
  }
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({
    required this.session,
    required this.record,
    required this.onMark,
  });

  final ClassSession session;
  final AttendanceRecord? record;
  final ValueChanged<AttendanceStatus> onMark;

  @override
  Widget build(BuildContext context) {
    final localDate = session.date;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(Fmt.date(localDate)),
      subtitle: Text(
        '${Fmt.minutes(session.slot.startMinutes)}–'
        '${Fmt.minutes(session.slot.endMinutes)} · '
        '${Labels.classType(session.slot.type)}',
      ),
      trailing: PopupMenuButton<AttendanceStatus>(
        initialValue: record?.status,
        onSelected: onMark,
        itemBuilder: (context) => [
          for (final status in AttendanceStatus.values)
            PopupMenuItem(
              value: status,
              child: Text(Labels.attendanceStatus(status)),
            ),
        ],
        child: Text(
          record == null ? '—' : Labels.attendanceStatus(record!.status),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: record == null
                ? Theme.of(context).colorScheme.onSurfaceVariant
                : null,
          ),
        ),
      ),
    );
  }
}

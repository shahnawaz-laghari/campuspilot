import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/campus_update.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/task.dart';
import '../attendance_actions.dart';
import '../labels.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/form_fields.dart';

/// Records a one-off announcement for [session]'s date.
Future<void> showCampusUpdateSheet(
  BuildContext context,
  TodaySession session,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => _CampusUpdateSheet(session: session),
  );
}

class _CampusUpdateSheet extends ConsumerStatefulWidget {
  const _CampusUpdateSheet({required this.session});

  final TodaySession session;

  @override
  ConsumerState<_CampusUpdateSheet> createState() => _CampusUpdateSheetState();
}

class _CampusUpdateSheetState extends ConsumerState<_CampusUpdateSheet> {
  CampusUpdateKind _kind = CampusUpdateKind.cancelled;
  final _note = TextEditingController();
  final _taskTitle = TextEditingController(text: 'Quiz');
  int? _newStart;
  int? _newEnd;
  int? _taskId;
  DateTime? _newDueDate;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final update = widget.session.update;
    if (update != null) {
      _kind = update.kind;
      _note.text = update.note ?? '';
      _newStart = update.newStartMinutes;
      _newEnd = update.newEndMinutes;
    }
  }

  @override
  void dispose() {
    _note.dispose();
    _taskTitle.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final session = widget.session;
    final repository = ref.read(campusUpdateRepositoryProvider);
    try {
      switch (_kind) {
        case CampusUpdateKind.cancelled:
          await repository.create(
            CampusUpdate(
              classSlotId: session.slot.id,
              date: session.date,
              kind: _kind,
            ),
          );
          await ref
              .read(attendanceActionsProvider)
              .mark(
                courseId: session.course.id,
                classSlotId: session.slot.id,
                date: session.date,
                status: AttendanceStatus.cancelled,
              );
        case CampusUpdateKind.roomChanged:
          await repository.create(
            CampusUpdate(
              classSlotId: session.slot.id,
              date: session.date,
              kind: _kind,
              note: _note.text.trim().isEmpty ? null : _note.text.trim(),
            ),
          );
        case CampusUpdateKind.rescheduled:
          await repository.create(
            CampusUpdate(
              classSlotId: session.slot.id,
              date: session.date,
              kind: _kind,
              newStartMinutes: _newStart,
              newEndMinutes: _newEnd,
            ),
          );
        case CampusUpdateKind.quizAnnounced:
          final now = ref.read(clockProvider)();
          final dueLocal = decodeDate(session.date);
          final draft = Task(
            courseId: session.course.id,
            title: _taskTitle.text.trim().isEmpty
                ? S.typeQuiz
                : _taskTitle.text.trim(),
            type: TaskType.quiz,
            dueAt: ref.read(toUtcProvider)(
              DateTime(
                dueLocal.year,
                dueLocal.month,
                dueLocal.day,
                23,
                59,
              ),
            ),
            createdAt: now,
            updatedAt: now,
          );
          await ref.read(taskRepositoryProvider).create(draft);
          await repository.create(
            CampusUpdate(
              classSlotId: session.slot.id,
              date: session.date,
              kind: _kind,
              note: _note.text.trim().isEmpty ? null : _note.text.trim(),
            ),
          );
        case CampusUpdateKind.deadlineExtended:
          final id = _taskId;
          final date = _newDueDate;
          if (id == null || date == null) break;
          final tasks = await ref.read(taskRepositoryProvider).getAll();
          for (final task in tasks) {
            if (task.id != id) continue;
            final dueLocal = ref.read(toLocalProvider)(task.dueAt);
            final updated = task.copyWith(
              dueAt: ref.read(toUtcProvider)(
                DateTime(
                  date.year,
                  date.month,
                  date.day,
                  dueLocal.hour,
                  dueLocal.minute,
                ),
              ),
              updatedAt: ref.read(clockProvider)(),
            );
            await ref.read(taskRepositoryProvider).update(updated);
          }
          await repository.create(
            CampusUpdate(
              classSlotId: session.slot.id,
              date: session.date,
              kind: _kind,
              taskId: id,
            ),
          );
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(S.updateSaved)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  static DateTime decodeDate(String date) {
    final parts = date.split('-');
    return DateTime(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final session = widget.session;
    final tasks = (ref.watch(tasksProvider).value ?? const <Task>[])
        .where((task) => task.courseId == session.course.id)
        .toList();

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(S.campusUpdate, style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text('${session.course.code} · ${session.date}'),
            const SizedBox(height: 12),
            DropdownButtonFormField<CampusUpdateKind>(
              initialValue: _kind,
              decoration: const InputDecoration(labelText: S.campusUpdateKind),
              items: [
                for (final kind in CampusUpdateKind.values)
                  DropdownMenuItem(
                    value: kind,
                    child: Text(Labels.campusUpdateKind(kind)),
                  ),
              ],
              onChanged: (value) =>
                  setState(() => _kind = value ?? CampusUpdateKind.cancelled),
            ),
            const SizedBox(height: 12),
            if (_kind == CampusUpdateKind.roomChanged)
              TextField(
                controller: _note,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(labelText: S.newRoom),
              ),
            if (_kind == CampusUpdateKind.rescheduled) ...[
              TimeField(
                label: S.newStartTime,
                minutes: _newStart ?? session.startMinutes,
                onPicked: (value) => setState(() => _newStart = value),
              ),
              const SizedBox(height: 12),
              TimeField(
                label: S.newEndTime,
                minutes: _newEnd ?? session.endMinutes,
                onPicked: (value) => setState(() => _newEnd = value),
              ),
            ],
            if (_kind == CampusUpdateKind.quizAnnounced) ...[
              TextField(
                controller: _taskTitle,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: S.taskTitle),
              ),
              const SizedBox(height: 8),
              Text(
                S.createQuizTask,
                style: theme.textTheme.bodySmall,
              ),
            ],
            if (_kind == CampusUpdateKind.deadlineExtended) ...[
              DropdownButtonFormField<int>(
                initialValue: _taskId,
                decoration: const InputDecoration(labelText: S.chooseTask),
                items: [
                  for (final task in tasks)
                    DropdownMenuItem(value: task.id, child: Text(task.title)),
                ],
                onChanged: (value) => setState(() => _taskId = value),
              ),
              const SizedBox(height: 12),
              DateField(
                label: S.taskDueDate,
                value: _newDueDate,
                onPicked: (value) => setState(() => _newDueDate = value),
              ),
            ],
            if (_kind == CampusUpdateKind.cancelled)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  S.classCancelled,
                  style: theme.textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(_saving ? S.loading : S.save),
            ),
          ],
        ),
      ),
    );
  }
}

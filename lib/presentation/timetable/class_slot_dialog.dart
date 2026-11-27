import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/class_slot.dart';
import '../../domain/models/course.dart';
import '../../domain/models/enums.dart';
import '../labels.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/form_fields.dart';

/// Adds (or edits) a weekly class slot. Returns the saved id, or null.
Future<int?> showClassSlotDialog(
  BuildContext context, {
  ClassSlot? existing,
}) {
  return showDialog<int>(
    context: context,
    builder: (context) => _ClassSlotDialog(existing: existing),
  );
}

class _ClassSlotDialog extends ConsumerStatefulWidget {
  const _ClassSlotDialog({this.existing});

  final ClassSlot? existing;

  @override
  ConsumerState<_ClassSlotDialog> createState() => _ClassSlotDialogState();
}

class _ClassSlotDialogState extends ConsumerState<_ClassSlotDialog> {
  late final TextEditingController _room;
  int? _courseId;
  late int _weekday;
  late int _startMinutes;
  late int _endMinutes;
  late ClassType _type;
  String? _error;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _room = TextEditingController(text: existing?.room ?? '');
    _courseId = existing?.courseId;
    _weekday = existing?.weekday ?? DateTime.monday;
    _startMinutes = existing?.startMinutes ?? 9 * 60;
    _endMinutes = existing?.endMinutes ?? 10 * 60;
    _type = existing?.type ?? ClassType.lecture;

    if (_courseId == null) {
      final courses = ref.read(coursesProvider).value ?? const <Course>[];
      if (courses.isNotEmpty) _courseId = courses.first.id;
    }
  }

  @override
  void dispose() {
    _room.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final courseId = _courseId;
    if (courseId == null) {
      setState(() => _error = S.requiredField);
      return;
    }
    if (_endMinutes <= _startMinutes) {
      setState(() => _error = S.endTimeBeforeStart);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });

    final repository = ref.read(classSlotRepositoryProvider);
    final room = _room.text.trim();
    try {
      late final int id;
      if (widget.existing == null) {
        id = await repository.create(
          ClassSlot(
            courseId: courseId,
            weekday: _weekday,
            startMinutes: _startMinutes,
            endMinutes: _endMinutes,
            room: room.isEmpty ? null : room,
            type: _type,
          ),
        );
      } else {
        id = widget.existing!.id;
        await repository.update(
          widget.existing!.copyWith(
            courseId: courseId,
            weekday: _weekday,
            startMinutes: _startMinutes,
            endMinutes: _endMinutes,
            room: room.isEmpty ? null : room,
            clearRoom: room.isEmpty,
            type: _type,
          ),
        );
      }
      if (mounted) Navigator.of(context).pop(id);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _delete() async {
    final existing = widget.existing;
    if (existing == null) return;
    await ref.read(classSlotRepositoryProvider).delete(existing.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];

    return AlertDialog(
      title: Text(widget.existing == null ? S.addClass : S.editClass),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<int>(
              initialValue: _courseId,
              decoration: const InputDecoration(labelText: S.taskCourse),
              items: [
                for (final course in courses)
                  DropdownMenuItem(
                    value: course.id,
                    child: Text('${course.code} · ${course.name}'),
                  ),
              ],
              onChanged: (value) => setState(() => _courseId = value),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              initialValue: _weekday,
              decoration: const InputDecoration(labelText: S.weekday),
              items: [
                for (var day = 1; day <= 7; day++)
                  DropdownMenuItem(
                    value: day,
                    child: Text(Labels.weekday(day)),
                  ),
              ],
              onChanged: (value) =>
                  setState(() => _weekday = value ?? DateTime.monday),
            ),
            const SizedBox(height: 12),
            TimeField(
              label: S.startTime,
              minutes: _startMinutes,
              onPicked: (value) => setState(() => _startMinutes = value),
            ),
            const SizedBox(height: 12),
            TimeField(
              label: S.endTime,
              minutes: _endMinutes,
              onPicked: (value) => setState(() => _endMinutes = value),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<ClassType>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: S.classType),
              items: [
                for (final type in ClassType.values)
                  DropdownMenuItem(
                    value: type,
                    child: Text(Labels.classType(type)),
                  ),
              ],
              onChanged: (value) =>
                  setState(() => _type = value ?? ClassType.lecture),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _room,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(labelText: S.room),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  _error!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
          ],
        ),
      ),
      actions: [
        if (widget.existing != null)
          TextButton(
            onPressed: _delete,
            child: const Text(S.delete),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(S.cancel),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(_saving ? S.loading : S.save),
        ),
      ],
    );
  }
}

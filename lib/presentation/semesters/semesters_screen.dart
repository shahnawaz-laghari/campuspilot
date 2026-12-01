import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/semester.dart';
import '../../domain/services/local_date.dart';
import '../format.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';
import '../widgets/form_fields.dart';

class SemestersScreen extends ConsumerStatefulWidget {
  const SemestersScreen({super.key});

  @override
  ConsumerState<SemestersScreen> createState() => _SemestersScreenState();
}

class _SemestersScreenState extends ConsumerState<SemestersScreen> {
  Future<void> _create() async {
    final result = await showDialog<_SemesterDraft>(
      context: context,
      builder: (context) => const _SemesterDialog(),
    );
    if (result == null) return;

    final repository = ref.read(semesterRepositoryProvider);
    final previousActive = ref.read(activeSemesterProvider).value;
    final id = await repository.create(
      Semester(
        name: result.name,
        startDate: result.start,
        endDate: result.end,
        isActive: true,
      ),
    );
    await repository.setActive(id);

    if (result.copyCourses &&
        previousActive != null &&
        previousActive.id != id) {
      await ref
          .read(courseRepositoryProvider)
          .copyCoursesFrom(previousActive.id, id);
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result.copyCourses ? S.copyCoursesDone : S.newSemester,
        ),
      ),
    );
  }

  Future<void> _edit(Semester semester) async {
    final result = await showDialog<_SemesterDraft>(
      context: context,
      builder: (context) => _SemesterDialog(existing: semester),
    );
    if (result == null) return;
    await ref.read(semesterRepositoryProvider).update(
      semester.copyWith(
        name: result.name,
        startDate: result.start,
        endDate: result.end,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final semesters = ref.watch(semestersProvider).value ?? const <Semester>[];

    return Scaffold(
      appBar: AppBar(title: const Text(S.semestersTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _create,
        icon: const Icon(Icons.add),
        label: const Text(S.newSemester),
      ),
      body: semesters.isEmpty
          ? const EmptyState(message: S.noCoursesYet)
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 96),
              itemCount: semesters.length,
              itemBuilder: (context, index) {
                final semester = semesters[index];
                final theme = Theme.of(context);
                return Card(
                  child: ListTile(
                    onTap: () => _edit(semester),
                    leading: Icon(
                      semester.isActive
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                      color: semester.isActive
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    title: Row(
                      children: [
                        Expanded(child: Text(semester.name)),
                        if (semester.isActive)
                          Chip(
                            label: const Text(S.activeSemester),
                            visualDensity: VisualDensity.compact,
                          ),
                      ],
                    ),
                    subtitle: Text(
                      '${Fmt.date(semester.startDate.toLocal())} - '
                      '${Fmt.date(semester.endDate.toLocal())}',
                    ),
                    trailing: semester.isActive
                        ? null
                        : TextButton(
                            onPressed: () async {
                              await ref
                                  .read(semesterRepositoryProvider)
                                  .setActive(semester.id);
                            },
                            child: const Text(S.setActive),
                          ),
                  ),
                );
              },
            ),
    );
  }
}

class _SemesterDraft {
  const _SemesterDraft({
    required this.name,
    required this.start,
    required this.end,
    required this.copyCourses,
  });

  final String name;
  final DateTime start;
  final DateTime end;
  final bool copyCourses;
}

class _SemesterDialog extends StatefulWidget {
  const _SemesterDialog({this.existing});

  final Semester? existing;

  @override
  State<_SemesterDialog> createState() => _SemesterDialogState();
}

class _SemesterDialogState extends State<_SemesterDialog> {
  late final TextEditingController _name;
  late DateTime _start;
  late DateTime _end;
  bool _copyCourses = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    final now = DateTime.now();
    _name = TextEditingController(text: existing?.name ?? '');
    _start = existing?.startDate.toLocal() ??
        localDateOf(now);
    _end = existing?.endDate.toLocal() ??
        localDateOf(now).add(const Duration(days: 120));
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.existing == null ? S.newSemester : S.editSemester,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: S.semesterName),
            ),
            const SizedBox(height: 12),
            DateField(
              label: S.startDate,
              value: _start,
              onPicked: (value) => setState(() => _start = value),
            ),
            const SizedBox(height: 12),
            DateField(
              label: S.endDate,
              value: _end,
              onPicked: (value) => setState(() => _end = value),
            ),
            if (widget.existing == null)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: const Text(S.copyFromPrevious),
                value: _copyCourses,
                onChanged: (value) =>
                    setState(() => _copyCourses = value ?? false),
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
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(S.cancel),
        ),
        FilledButton(
          onPressed: () {
            final name = _name.text.trim();
            if (name.isEmpty) {
              setState(() => _error = S.requiredField);
              return;
            }
            if (!_end.isAfter(_start)) {
              setState(() => _error = S.endBeforeStart);
              return;
            }
            Navigator.of(context).pop(
              _SemesterDraft(
                name: name,
                start: localDateOf(_start),
                end: localDateOf(_end),
                copyCourses: _copyCourses,
              ),
            );
          },
          child: const Text(S.save),
        ),
      ],
    );
  }
}

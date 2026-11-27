import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/app_settings.dart';
import '../../domain/models/grading_scale.dart';
import '../format.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/form_fields.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(settingsProvider);
    final settings = settingsAsync.value ?? const AppSettings();
    final notifier = ref.read(settingsProvider.notifier);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text(S.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          _SectionLabel(S.reminders),
          ListTile(
            leading: const Icon(Icons.alarm),
            title: const Text(S.reminderTime),
            subtitle: Text(Fmt.minutes(settings.reminderTime)),
            onTap: () async {
              final picked = await pickMinutes(
                context,
                initialMinutes: settings.reminderTime,
              );
              if (picked == null) return;
              await notifier.change(
                (value) => value.copyWith(reminderTime: picked),
              );
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.summarize_outlined),
            title: const Text(S.dailySummary),
            subtitle: const Text(S.dailySummaryHelp),
            value: settings.dailySummaryEnabled,
            onChanged: (value) => notifier.change(
              (current) => current.copyWith(dailySummaryEnabled: value),
            ),
          ),
          if (settings.dailySummaryEnabled)
            ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text(S.dailySummaryTime),
              subtitle: Text(Fmt.minutes(settings.dailySummaryMinutes)),
              onTap: () async {
                final picked = await pickMinutes(
                  context,
                  initialMinutes: settings.dailySummaryMinutes,
                );
                if (picked == null) return;
                await notifier.change(
                  (value) => value.copyWith(dailySummaryMinutes: picked),
                );
              },
            ),
          const Divider(),
          _SectionLabel(S.workloadSettings),
          ListTile(
            leading: const Icon(Icons.local_fire_department_outlined),
            title: const Text(S.workloadCount),
            subtitle: Text('${settings.workloadCount}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: settings.workloadCount <= 1
                      ? null
                      : () => notifier.change(
                          (value) => value.copyWith(
                            workloadCount: value.workloadCount - 1,
                          ),
                        ),
                  icon: const Icon(Icons.remove_circle_outline),
                  tooltip: S.workloadCount,
                ),
                IconButton(
                  onPressed: () => notifier.change(
                    (value) => value.copyWith(
                      workloadCount: value.workloadCount + 1,
                    ),
                  ),
                  icon: const Icon(Icons.add_circle_outline),
                  tooltip: S.workloadCount,
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.date_range_outlined),
            title: const Text(S.workloadWindow),
            subtitle: Text('${settings.workloadWindowDays}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: settings.workloadWindowDays <= 1
                      ? null
                      : () => notifier.change(
                          (value) => value.copyWith(
                            workloadWindowDays: value.workloadWindowDays - 1,
                          ),
                        ),
                  icon: const Icon(Icons.remove_circle_outline),
                  tooltip: S.workloadWindow,
                ),
                IconButton(
                  onPressed: () => notifier.change(
                    (value) => value.copyWith(
                      workloadWindowDays: value.workloadWindowDays + 1,
                    ),
                  ),
                  icon: const Icon(Icons.add_circle_outline),
                  tooltip: S.workloadWindow,
                ),
              ],
            ),
          ),
          const Divider(),
          _SectionLabel(S.attendanceOverview),
          SwitchListTile(
            secondary: const Icon(Icons.fact_check_outlined),
            title: const Text(S.excusedCountsAsHeld),
            subtitle: const Text(S.excusedHelp),
            value: settings.excusedCountsAsHeld,
            onChanged: (value) => notifier.change(
              (current) => current.copyWith(excusedCountsAsHeld: value),
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.grading_outlined),
            title: const Text(S.gradingScale),
            subtitle: Text('${settings.effectiveScale.entries.length} rows'),
            onTap: () => _showScaleEditor(context, ref, settings),
          ),
          const Divider(),
          _SectionLabel(S.backup),
          ListTile(
            leading: const Icon(Icons.save_alt_outlined),
            title: const Text(S.exportData),
            subtitle: const Text(S.exportHelp),
            onTap: () => context.push('/backup'),
          ),
          ListTile(
            leading: const Icon(Icons.file_download_outlined),
            title: const Text(S.importData),
            subtitle: const Text(S.importHelp),
            onTap: () => context.push('/backup'),
          ),
          const Divider(),
          _SectionLabel(S.about),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              S.aboutBody,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showScaleEditor(
    BuildContext context,
    WidgetRef ref,
    AppSettings settings,
  ) async {
    final scale = settings.effectiveScale;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _ScaleEditor(scale: scale),
    );
  }
}

class _ScaleEditor extends ConsumerStatefulWidget {
  const _ScaleEditor({required this.scale});

  final GradingScale scale;

  @override
  ConsumerState<_ScaleEditor> createState() => _ScaleEditorState();
}

class _ScaleEditorState extends ConsumerState<_ScaleEditor> {
  late final List<GradingScaleEntry> _entries = [...widget.scale.entries];

  Future<void> _addOrEdit({GradingScaleEntry? existing}) async {
    final result = await showDialog<GradingScaleEntry>(
      context: context,
      builder: (context) => _EntryDialog(existing: existing),
    );
    if (result == null) return;
    setState(() {
      if (existing != null) {
        final index = _entries.indexOf(existing);
        if (index >= 0) _entries[index] = result;
      } else {
        _entries.add(result);
      }
    });
  }

  Future<void> _save() async {
    if (_entries.isEmpty) return;
    await ref.read(settingsProvider.notifier).change(
      (current) => current.copyWith(gradingScale: GradingScale(_entries)),
    );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sorted = [..._entries]
      ..sort((a, b) => b.minPercent.compareTo(a.minPercent));

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  Text(S.gradingScale, style: theme.textTheme.titleLarge),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => _addOrEdit(),
                    icon: const Icon(Icons.add),
                    label: const Text(S.addScaleEntry),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                S.gradingScaleHelp,
                style: theme.textTheme.bodySmall,
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  for (final entry in sorted)
                    Card(
                      margin: const EdgeInsets.symmetric(vertical: 3),
                      child: ListTile(
                        dense: true,
                        title: Text(
                          '${entry.minPercent.toStringAsFixed(0)}% → '
                          '${entry.letter} (${entry.points.toStringAsFixed(2)})',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit_outlined),
                              tooltip: S.edit,
                              onPressed: () => _addOrEdit(existing: entry),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              tooltip: S.delete,
                              onPressed: () => setState(
                                () => _entries.remove(entry),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _entries.isEmpty ? null : _save,
                  child: const Text(S.save),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EntryDialog extends StatefulWidget {
  const _EntryDialog({this.existing});

  final GradingScaleEntry? existing;

  @override
  State<_EntryDialog> createState() => _EntryDialogState();
}

class _EntryDialogState extends State<_EntryDialog> {
  late final TextEditingController _min = TextEditingController(
    text: widget.existing?.minPercent.toStringAsFixed(0) ?? '',
  );
  late final TextEditingController _letter = TextEditingController(
    text: widget.existing?.letter ?? '',
  );
  late final TextEditingController _points = TextEditingController(
    text: widget.existing?.points.toStringAsFixed(2) ?? '',
  );

  @override
  void dispose() {
    _min.dispose();
    _letter.dispose();
    _points.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(S.gradingScale),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _min,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: S.percentLabel),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _letter,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(labelText: S.letterGrade),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _points,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: S.gradePoints),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(S.cancel),
        ),
        FilledButton(
          onPressed: () {
            final min = double.tryParse(_min.text.trim());
            final points = double.tryParse(_points.text.trim());
            final letter = _letter.text.trim();
            if (min == null ||
                points == null ||
                letter.isEmpty ||
                min < 0 ||
                min > 100) {
              return;
            }
            Navigator.of(context).pop(
              GradingScaleEntry(
                minPercent: min,
                letter: letter,
                points: points,
              ),
            );
          },
          child: const Text(S.save),
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

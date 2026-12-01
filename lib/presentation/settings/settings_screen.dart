import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/models/app_settings.dart';
import '../format.dart';
import '../providers.dart';
import '../reminder_coordinator.dart';
import '../strings.dart';
import '../widgets/form_fields.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider).value ?? const AppSettings();
    final notifier = ref.read(settingsProvider.notifier);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text(S.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          _SectionHeader(S.reminders),
          _SettingsCard(
            children: [
              ListTile(
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.alarm_rounded,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                title: const Text(S.reminderTime),
                subtitle: Text(Fmt.minutes(settings.reminderTime)),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: scheme.onSurfaceVariant,
                ),
                onTap: () async {
                  final picked = await pickMinutes(
                    context,
                    initialMinutes: settings.reminderTime,
                  );
                  if (picked == null) return;
                  await notifier.change(
                    (value) => value.copyWith(reminderTime: picked),
                  );
                  await ref
                      .read(reminderCoordinatorProvider)
                      .rescheduleAll();
                },
              ),
              _Divider(),
              SwitchListTile(
                secondary: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: scheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.summarize_rounded,
                    color: scheme.onSecondaryContainer,
                  ),
                ),
                title: const Text(S.dailySummary),
                subtitle: Text(S.dailySummaryHelp),
                value: settings.dailySummaryEnabled,
                onChanged: (value) => notifier.change(
                  (current) => current.copyWith(dailySummaryEnabled: value),
                ),
              ),
              if (settings.dailySummaryEnabled) _Divider(),
              if (settings.dailySummaryEnabled)
                ListTile(
                  leading: const SizedBox(width: 44),
                  title: const Text(S.dailySummaryTime),
                  subtitle: Text(Fmt.minutes(settings.dailySummaryMinutes)),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: scheme.onSurfaceVariant,
                  ),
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
            ],
          ),
          _SectionHeader(S.workloadSettings),
          _SettingsCard(
            children: [
              ListTile(
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: scheme.tertiaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.local_fire_department_rounded,
                    color: scheme.onTertiaryContainer,
                  ),
                ),
                title: const Text(S.workloadCount),
                subtitle: Text('${settings.workloadCount}'),
                trailing: _Stepper(
                  value: settings.workloadCount,
                  min: 1,
                  onChanged: (value) =>
                      notifier.change((v) => v.copyWith(workloadCount: value)),
                ),
              ),
              _Divider(),
              ListTile(
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.date_range_rounded,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                title: const Text(S.workloadWindow),
                subtitle: Text('${settings.workloadWindowDays}'),
                trailing: _Stepper(
                  value: settings.workloadWindowDays,
                  min: 1,
                  onChanged: (value) => notifier.change(
                    (v) => v.copyWith(workloadWindowDays: value),
                  ),
                ),
              ),
            ],
          ),
          _SectionHeader(S.backup),
          _SettingsCard(
            children: [
              ListTile(
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: scheme.secondaryContainer.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.save_alt_rounded,
                    color: scheme.onSecondaryContainer,
                  ),
                ),
                title: const Text(S.exportData),
                subtitle: const Text(S.exportHelp),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  color: scheme.onSurfaceVariant,
                ),
                onTap: () => context.push('/backup'),
              ),
            ],
          ),
          _SectionHeader(S.about),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: scheme.outlineVariant.withValues(alpha: 0.5),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.info_outline_rounded,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      S.aboutBody,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 18,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 4),
        elevation: 0,
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        child: Column(children: children),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 72),
      child: Divider(
        height: 1,
        thickness: 1,
        color: Theme.of(context).colorScheme.outlineVariant
            .withValues(alpha: 0.5),
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.value,
    required this.min,
    required this.onChanged,
  });

  final int value;
  final int min;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: value <= min ? null : () => onChanged(value - 1),
          icon: const Icon(Icons.remove_circle_outline_rounded),
          iconSize: 22,
          color: scheme.primary,
        ),
        Container(
          width: 32,
          alignment: Alignment.center,
          child: Text(
            '$value',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        IconButton(
          onPressed: () => onChanged(value + 1),
          icon: const Icon(Icons.add_circle_outline_rounded),
          iconSize: 22,
          color: scheme.primary,
        ),
      ],
    );
  }
}

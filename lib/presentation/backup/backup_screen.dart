import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'backup_share_io.dart'
    if (dart.library.html) 'backup_share_web.dart';
import '../providers.dart';
import '../reminder_coordinator.dart';
import '../strings.dart';
import '../widgets/confirm_dialog.dart';

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  bool _busy = false;

  Future<void> _exportJson() async {
    setState(() => _busy = true);
    try {
      final json = await ref.read(backupRepositoryProvider).exportJson();
      await shareBackupText(json, 'campuspilot-backup.json');
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text(S.exportFailed)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportTasksCsv() async {
    setState(() => _busy = true);
    try {
      final csv = await ref.read(backupRepositoryProvider).exportTasksCsv();
      await shareBackupText(csv, 'campuspilot-tasks.csv');
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text(S.exportFailed)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _import() async {
    List<PlatformFile> files;
    try {
      files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
    } on Object {
      files = const [];
    }
    if (files.isEmpty) return;

    late final String content;
    try {
      final bytes = await files.first.readAsBytes();
      content = utf8.decode(bytes);
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text(S.importFailed)));
      }
      return;
    }
    if (!mounted) return;

    final confirmed = await showConfirmDialog(
      context,
      title: S.importConfirmTitle,
      body: S.importConfirmBody,
      confirmLabel: S.restore,
    );
    if (!confirmed || !mounted) return;

    setState(() => _busy = true);
    try {
      await ref.read(backupRepositoryProvider).importJson(content);
      // Restored settings and tasks must be reflected immediately, including
      // their notifications.
      ref.invalidate(settingsProvider);
      await ref.read(reminderCoordinatorProvider).rescheduleAll();
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(S.importDone)));
    } on Object {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(S.importFailed)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text(S.backup)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(S.exportHelp, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _busy ? null : _exportJson,
            icon: const Icon(Icons.save_alt_outlined),
            label: const Text(S.exportData),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _busy ? null : _exportTasksCsv,
            icon: const Icon(Icons.table_chart_outlined),
            label: const Text(S.exportTasksCsv),
          ),
          const Divider(height: 32),
          Text(S.importHelp, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            onPressed: _busy ? null : _import,
            icon: const Icon(Icons.file_download_outlined),
            label: const Text(S.importData),
          ),
          if (_busy)
            const Padding(
              padding: EdgeInsets.only(top: 24),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}

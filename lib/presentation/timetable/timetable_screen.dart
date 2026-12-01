import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';
import '../strings.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/empty_state.dart';

/// A deliberately simple timetable: one picture the student uploads.
class TimetableScreen extends ConsumerWidget {
  const TimetableScreen({super.key});

  Widget _emptyState(BuildContext context, WidgetRef ref) {
    return EmptyState(
      message: S.noTimetableYet,
      icon: Icons.calendar_month_rounded,
      actionLabel: S.addPicture,
      onAction: () => _pickPicture(context, ref),
    );
  }

  Future<void> _pickPicture(BuildContext context, WidgetRef ref) async {
    final picked = await FilePicker.pickFiles(type: FileType.image);
    if (picked.isEmpty) return;
    final bytes = await picked.first.readAsBytes();
    if (!context.mounted) return;

    await ref.read(timetableRepositoryProvider).save(bytes);
    ref.invalidate(timetablePictureProvider);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text(S.pictureSaved)));
  }

  Future<void> _deletePicture(BuildContext context, WidgetRef ref) async {
    final confirmed = await showConfirmDialog(
      context,
      title: S.deletePictureTitle,
      body: S.timetableHelp,
      confirmLabel: S.delete,
    );
    if (!confirmed || !context.mounted) return;

    await ref.read(timetableRepositoryProvider).clear();
    ref.invalidate(timetablePictureProvider);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text(S.pictureDeleted)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picture = ref.watch(timetablePictureProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(S.timetableTitle),
        actions: [
          picture.when(
            data: (bytes) => bytes == null
                ? const SizedBox.shrink()
                : IconButton(
                    onPressed: () => _deletePicture(context, ref),
                    icon: const Icon(Icons.delete_outline_rounded),
                    tooltip: S.delete,
                  ),
            loading: () => const SizedBox.shrink(),
            error: (_, _) => const SizedBox.shrink(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _pickPicture(context, ref),
        icon: const Icon(Icons.image_rounded),
        label: Text(picture.value == null ? S.addPicture : S.replacePicture),
      ),
      body: picture.when(
        loading: () => _emptyState(context, ref),
        error: (_, _) => _emptyState(context, ref),
        data: (bytes) {
          if (bytes == null) return _emptyState(context, ref);
          return Column(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: InteractiveViewer(
                      minScale: 0.5,
                      maxScale: 4,
                      child: Image.memory(
                        bytes,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => Center(
                          child: Icon(
                            Icons.broken_image_rounded,
                            size: 64,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                child: Text(
                  S.timetableHelp,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

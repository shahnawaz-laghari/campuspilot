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

  Future<void> _pickPicture(BuildContext context, WidgetRef ref) async {
    final picked = await FilePicker.pickFiles(type: FileType.image);
    if (picked.isEmpty) return;
    final bytes = await picked.first.readAsBytes();
    if (!context.mounted) return;

    await ref.read(timetableRepositoryProvider).save(bytes);
    ref.invalidate(timetablePictureProvider);
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text(S.pictureSaved)));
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
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text(S.pictureDeleted)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picture = ref.watch(timetablePictureProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(S.timetableTitle),
        actions: [
          picture.when(
            data: (bytes) => bytes == null
                ? const SizedBox.shrink()
                : IconButton(
                    onPressed: () => _deletePicture(context, ref),
                    icon: const Icon(Icons.delete_outline),
                    tooltip: S.delete,
                  ),
            loading: () => const SizedBox.shrink(),
            error: (_, _) => const SizedBox.shrink(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _pickPicture(context, ref),
        icon: const Icon(Icons.image_outlined),
        label: Text(
          picture.value == null ? S.addPicture : S.replacePicture,
        ),
      ),
      body: picture.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => ErrorState(
          message: S.errorBody,
          onRetry: () => ref.invalidate(timetablePictureProvider),
        ),
        data: (bytes) {
          if (bytes == null) {
            return EmptyState(
              message: S.noTimetableYet,
              icon: Icons.image_outlined,
              actionLabel: S.addPicture,
              onAction: () => _pickPicture(context, ref),
            );
          }
          return Column(
            children: [
              Expanded(
                child: InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Image.memory(
                      bytes,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) =>
                          const Icon(Icons.broken_image_outlined, size: 64),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 96),
                child: Text(
                  S.timetableHelp,
                  style: Theme.of(context).textTheme.bodySmall,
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

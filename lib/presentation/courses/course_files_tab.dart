import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../domain/models/course.dart';
import '../../domain/models/course_file.dart';
import '../../domain/models/course_folder.dart';
import '../../domain/services/mime_types.dart';
import '../../data/document_picker.dart';
import '../format.dart';
import '../files/file_opener.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/empty_state.dart';

class CourseFilesTab extends ConsumerStatefulWidget {
  const CourseFilesTab({super.key, required this.course});

  final Course course;

  @override
  ConsumerState<CourseFilesTab> createState() => _CourseFilesTabState();
}

class _CourseFilesTabState extends ConsumerState<CourseFilesTab> {
  int? _folderId;

  @override
  Widget build(BuildContext context) {
    final folders =
        ref.watch(courseFoldersProvider(widget.course.id)).value ??
        const <CourseFolder>[];
    final files =
        ref.watch(courseFilesProvider(widget.course.id)).value ??
        const <CourseFile>[];
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final visibleFolders = folders
        .where((folder) => folder.parentId == _folderId)
        .toList();
    final visibleFiles = files
        .where((file) => file.folderId == _folderId)
        .toList();

    final current = _folderId == null
        ? null
        : folders.where((folder) => folder.id == _folderId).firstOrNull;

    return Scaffold(
      body: Column(
        children: [
          _Breadcrumb(
            current: current,
            folders: folders,
            onRoot: () => setState(() => _folderId = null),
            onPick: (id) => setState(() => _folderId = id),
          ),
          if (_folderId == null)
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
              child: Text(
                S.filesHelp,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          Expanded(
            child: visibleFolders.isEmpty && visibleFiles.isEmpty
                ? EmptyState(
                    message: S.noFilesHere,
                    icon: Icons.folder_off_outlined,
                  )
                : ListView(
                    padding: const EdgeInsets.only(bottom: 16),
                    children: [
                      for (final folder in visibleFolders)
                        Card(
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            leading: Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: scheme.secondaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.folder_outlined,
                                color: scheme.onSecondaryContainer,
                              ),
                            ),
                            title: Text(
                              folder.name,
                              style: theme.textTheme.titleMedium,
                            ),
                            subtitle: Text(
                              '${_countInside(folder.id, folders, files)} - '
                              '${Fmt.date(folder.createdAt.toLocal())}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () => _deleteFolder(folder),
                                  icon: const Icon(Icons.delete_outline),
                                  tooltip: S.delete,
                                ),
                                const Icon(Icons.chevron_right),
                              ],
                            ),
                            onTap: () => setState(() => _folderId = folder.id),
                          ),
                        ),
                      for (final file in visibleFiles)
                        Card(
                          child: ListTile(
                            onTap: () => _open(file),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            leading: Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: scheme.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                _iconFor(file.name),
                                color: scheme.primary,
                              ),
                            ),
                            title: Text(
                              file.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium,
                            ),
                            subtitle: Text(
                              '${file.sizeLabel} - '
                              '${Fmt.date(file.createdAt.toLocal())}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () => _share(file),
                                  icon: const Icon(Icons.ios_share_outlined),
                                  tooltip: S.shareFile,
                                ),
                                IconButton(
                                  onPressed: () => _deleteFile(file),
                                  icon: const Icon(Icons.delete_outline),
                                  tooltip: S.delete,
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _newFolder,
                      icon: const Icon(Icons.create_new_folder_outlined),
                      label: const Text(S.newFolder),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _addFiles,
                      icon: const Icon(Icons.upload_file_outlined),
                      label: const Text(S.addFile),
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

  String _countInside(
    int folderId,
    List<CourseFolder> folders,
    List<CourseFile> files,
  ) {
    final subfolders = folders.where((f) => f.parentId == folderId).length;
    final count = files.where((f) => f.folderId == folderId).length;
    return '$count ${S.filesWord} - $subfolders ${S.foldersWord}';
  }

  IconData _iconFor(String name) {
    final lower = name.toLowerCase();
    if (lower.endsWith('.pdf')) return Icons.picture_as_pdf_outlined;
    if (lower.endsWith('.doc') || lower.endsWith('.docx')) {
      return Icons.description_outlined;
    }
    if (lower.endsWith('.png') ||
        lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg')) {
      return Icons.image_outlined;
    }
    if (lower.endsWith('.zip') || lower.endsWith('.rar')) {
      return Icons.folder_zip_outlined;
    }
    return Icons.insert_drive_file_outlined;
  }

  Future<void> _newFolder() async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(S.newFolder),
        content: TextField(
          controller: controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: S.folderName),
          onSubmitted: (value) => Navigator.of(context).pop(value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(S.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: const Text(S.save),
          ),
        ],
      ),
    );
    final trimmed = name?.trim();
    if (trimmed == null || trimmed.isEmpty) return;

    await ref
        .read(courseFileRepositoryProvider)
        .createFolder(
          CourseFolder(
            courseId: widget.course.id,
            parentId: _folderId,
            name: trimmed,
            createdAt: ref.read(clockProvider)(),
          ),
        );
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text(S.folderCreated)));
    }
  }

  Future<void> _addFiles() async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                child: Text(
                  S.chooseFileType,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  S.pickerHelp,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              ListTile(
                leading: const Icon(Icons.image_outlined),
                title: Text(S.addPicture),
                onTap: () => Navigator.of(context).pop('image'),
              ),
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text(S.addDocument),
                onTap: () => Navigator.of(context).pop('document'),
              ),
              if (!kIsWeb)
                ListTile(
                  leading: const Icon(Icons.folder_open_outlined),
                  title: const Text(S.browseFolder),
                  onTap: () => Navigator.of(context).pop('folder'),
                ),
              if (!kIsWeb)
                ListTile(
                  leading: const Icon(Icons.storage_outlined),
                  title: const Text(S.deviceFileBrowser),
                  onTap: () => Navigator.of(context).pop('local'),
                ),
            ],
          ),
        ),
      ),
    );
    if (choice == null || !mounted) return;

    if (choice == 'folder' || choice == 'local') {
      final picked = await context.push<List<PickedDocument>>(
        choice == 'folder' ? '/storage-browser' : '/local-storage-browser',
      );
      if (picked == null || picked.isEmpty || !mounted) return;
      await _savePicked(picked);
      return;
    }

    final List<PickedDocument> picked;
    if (choice == 'image') {
      final files = await FilePicker.pickFiles(type: FileType.image);
      picked = [
        for (final file in files)
          PickedDocument(name: file.name, bytes: await file.readAsBytes()),
      ];
    } else {
      picked = await const NativeDocumentPicker().pick();
    }
    if (picked.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text(S.noFileSelected)));
      }
      return;
    }

    await _savePicked(picked);
  }

  Future<void> _savePicked(List<PickedDocument> picked) async {
    final repository = ref.read(courseFileRepositoryProvider);
    var added = 0;
    for (final file in picked) {
      try {
        await repository.addFile(
          courseId: widget.course.id,
          folderId: _folderId,
          name: file.name,
          bytes: file.bytes,
          mimeType: mimeForFileName(file.name),
          nowUtc: ref.read(clockProvider)(),
        );
        added++;
      } on Object {
        // Keep going; one unreadable file must not block the others.
      }
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(added == 0 ? S.uploadFailed : S.fileAdded)),
    );
  }

  Future<void> _open(CourseFile file) async {
    try {
      final repository = ref.read(courseFileRepositoryProvider);
      final path = await repository.localPath(file.id);
      final bytes = await repository.readFile(file.id);
      await openDocument(
        path: path,
        name: file.name,
        mimeType: file.mimeType ?? mimeForFileName(file.name),
        bytes: bytes,
      );
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text(S.openFailed)));
      }
    }
  }

  Future<void> _share(CourseFile file) async {
    try {
      final bytes = await ref
          .read(courseFileRepositoryProvider)
          .readFile(file.id);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile.fromData(bytes, name: file.name)],
          subject: file.name,
        ),
      );
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text(S.errorBody)));
      }
    }
  }

  Future<void> _deleteFile(CourseFile file) async {
    final confirmed = await showConfirmDialog(
      context,
      title: S.deleteFileTitle,
      body: file.name,
    );
    if (!confirmed) return;
    await ref.read(courseFileRepositoryProvider).deleteFile(file.id);
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text(S.fileDeleted)));
    }
  }

  Future<void> _deleteFolder(CourseFolder folder) async {
    final confirmed = await showConfirmDialog(
      context,
      title: S.deleteFolderTitle,
      body: S.deleteFolderBody,
    );
    if (!confirmed) return;
    await ref.read(courseFileRepositoryProvider).deleteFolder(folder.id);
    if (mounted) setState(() => _folderId = null);
  }
}

class _Breadcrumb extends StatelessWidget {
  const _Breadcrumb({
    required this.current,
    required this.folders,
    required this.onRoot,
    required this.onPick,
  });

  final CourseFolder? current;
  final List<CourseFolder> folders;
  final VoidCallback onRoot;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    final chain = <CourseFolder>[];
    var node = current;
    while (node != null) {
      chain.insert(0, node);
      final parentId = node.parentId;
      node = parentId == null
          ? null
          : folders.where((folder) => folder.id == parentId).firstOrNull;
    }

    return Container(
      width: double.infinity,
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            TextButton(onPressed: onRoot, child: const Text(S.rootFolder)),
            for (final folder in chain) ...[
              const Icon(Icons.chevron_right, size: 18),
              TextButton(
                onPressed: () => onPick(folder.id),
                child: Text(folder.name),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';

import '../../data/document_picker.dart';
import '../format.dart';
import '../providers.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';

/// Browses only the folder the student granted through Android SAF.
class StorageBrowserScreen extends ConsumerStatefulWidget {
  const StorageBrowserScreen({super.key});

  @override
  ConsumerState<StorageBrowserScreen> createState() =>
      _StorageBrowserScreenState();
}

class _StorageBrowserScreenState extends ConsumerState<StorageBrowserScreen> {
  String? _treeUri;
  String? _parentId;
  List<StorageEntry> _entries = const [];
  final Set<String> _selected = {};
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _restore();
  }

  Future<void> _restore() async {
    final uri = await ref.read(storageAccessRepositoryProvider).getTreeUri();
    if (!mounted) return;
    setState(() => _treeUri = uri);
    if (uri != null) await _load();
  }

  Future<void> _grantFolder() async {
    if (kIsWeb) return;
    try {
      final uri = await const NativeDocumentPicker().pickFolder();
      if (uri == null || !mounted) return;
      await ref.read(storageAccessRepositoryProvider).setTreeUri(uri);
      setState(() {
        _treeUri = uri;
        _parentId = null;
        _selected.clear();
        _error = null;
      });
      await _load();
    } on PlatformException catch (e) {
      _showError(e.code == 'permission_denied'
          ? S.permissionDenied
          : S.browseError);
    } on Object {
      _showError(S.browseError);
    }
  }

  Future<void> _load() async {
    final treeUri = _treeUri;
    if (treeUri == null) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final entries = await const NativeDocumentPicker().listFolder(
        treeUri: treeUri,
        parentId: _parentId,
      );
      if (!mounted) return;
      entries.sort((a, b) {
        if (a.isDirectory != b.isDirectory) return a.isDirectory ? -1 : 1;
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });
      setState(() => _entries = entries);
    } on PlatformException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.code == 'permission_denied'
            ? S.permissionDenied
            : S.browseError;
        _entries = const [];
      });
      if (e.code == 'permission_denied') {
        await ref.read(storageAccessRepositoryProvider).setTreeUri(null);
      }
    } on Object {
      if (!mounted) return;
      setState(() {
        _error = S.browseError;
        _entries = const [];
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    setState(() {
      _error = message;
      _entries = const [];
    });
  }

  void _openFolder(StorageEntry entry) {
    setState(() {
      _parentId = entry.id;
      _selected.clear();
    });
    _load();
  }

  void _goUp() {
    setState(() {
      _parentId = null;
      _selected.clear();
    });
    _load();
  }

  Future<void> _import() async {
    if (_selected.isEmpty) return;
    try {
      final picked = await const NativeDocumentPicker()
          .copyDocuments(_selected.toList());
      if (!mounted || picked.isEmpty) return;
      Navigator.of(context).pop(picked);
    } on Object {
      _showError(S.browseError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(S.storageBrowser),
        actions: [
          if (_treeUri != null)
            IconButton(
              onPressed: _grantFolder,
              icon: const Icon(Icons.folder_open_outlined),
              tooltip: S.changeFolder,
            ),
        ],
      ),
      body: Column(
        children: [
          if (_parentId != null)
            ListTile(
              dense: true,
              leading: const Icon(Icons.arrow_upward),
              title: Text(S.up),
              onTap: _goUp,
            ),
          Expanded(
            child: _treeUri == null
                ? EmptyState(
                    message: S.grantFolderBody,
                    icon: Icons.folder_off_outlined,
                    actionLabel: S.grantFolder,
                    onAction: _grantFolder,
                  )
                : _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _error!,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: theme.colorScheme.error),
                          ),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: _grantFolder,
                            child: const Text(S.grantFolder),
                          ),
                        ],
                      ),
                    ),
                  )
                : _entries.isEmpty
                ? const EmptyState(
                    message: S.noItemsHere,
                    icon: Icons.folder_off_outlined,
                  )
                : ListView.builder(
                    itemCount: _entries.length,
                    itemBuilder: (context, index) {
                      final entry = _entries[index];
                      final selected = _selected.contains(entry.uri);
                      return ListTile(
                        leading: Icon(
                          entry.isDirectory
                              ? Icons.folder_outlined
                              : Icons.insert_drive_file_outlined,
                          color: entry.isDirectory
                              ? theme.colorScheme.primary
                              : theme.colorScheme.onSurfaceVariant,
                        ),
                        title: Text(
                          entry.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: entry.isDirectory
                            ? null
                            : Text(
                                '${Fmt.bytes(entry.size)}'
                                '${entry.mimeType == null ? '' : ' - ${entry.mimeType}'}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                        trailing: entry.isDirectory
                            ? const Icon(Icons.chevron_right)
                            : Checkbox(
                                value: selected,
                                onChanged: (value) => setState(() {
                                  if (value ?? false) {
                                    _selected.add(entry.uri);
                                  } else {
                                    _selected.remove(entry.uri);
                                  }
                                }),
                              ),
                        onTap: entry.isDirectory
                            ? () => _openFolder(entry)
                            : () => setState(() {
                                if (selected) {
                                  _selected.remove(entry.uri);
                                } else {
                                  _selected.add(entry.uri);
                                }
                              }),
                      );
                    },
                  ),
          ),
          if (_selected.isNotEmpty)
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: FilledButton.icon(
                  onPressed: _import,
                  icon: const Icon(Icons.file_download_outlined),
                  label: Text('${S.importSelected} (${_selected.length})'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

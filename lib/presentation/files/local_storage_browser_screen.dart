import 'package:flutter/material.dart';

import '../../data/document_picker.dart';
import '../../data/local_file_browser.dart';
import '../format.dart';
import '../strings.dart';
import '../widgets/empty_state.dart';

/// Optional in-app browser using Android all-files access.
///
/// This is a fallback for devices where the system document picker is broken.
class LocalStorageBrowserScreen extends StatefulWidget {
  const LocalStorageBrowserScreen({super.key});

  @override
  State<LocalStorageBrowserScreen> createState() =>
      _LocalStorageBrowserScreenState();
}

class _LocalStorageBrowserScreenState extends State<LocalStorageBrowserScreen>
    with WidgetsBindingObserver {
  final _browser = const NativeLocalFileBrowser();

  Map<String, String> _roots = const {};
  String? _path;
  List<LocalFileEntry> _entries = const [];
  final Set<String> _selected = {};
  bool _granted = false;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _prepare();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) _prepare();
  }

  Future<void> _prepare() async {
    setState(() => _loading = true);
    final granted = await _browser.ensurePermission();
    if (!mounted) return;
    if (!granted) {
      setState(() {
        _granted = false;
        _loading = false;
        _error = S.permissionStillDenied;
        _entries = const [];
      });
      return;
    }

    final roots = await _browser.storageRoots();
    if (!mounted) return;
    final path = _path ?? roots['Download'] ?? roots.values.firstOrNull;
    setState(() {
      _granted = true;
      _error = null;
      _roots = roots;
      _path = path;
    });
    await _load();
  }

  Future<void> _load() async {
    final path = _path;
    if (path == null) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final entries = await _browser.list(path);
      if (!mounted) return;
      setState(() => _entries = entries);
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

  void _openFolder(LocalFileEntry entry) {
    setState(() {
      _path = entry.path;
      _selected.clear();
    });
    _load();
  }

  void _goUp() {
    final path = _path;
    if (path == null) return;
    final segments = path.split(RegExp(r'[\\/]'))..removeWhere((p) => p.isEmpty);
    if (segments.isEmpty) return;
    segments.removeLast();
    setState(() {
      _path = segments.isEmpty ? '/' : '/${segments.join('/')}';
      _selected.clear();
    });
    _load();
  }

  Future<void> _import() async {
    final picked = <PickedDocument>[];
    for (final path in _selected) {
      try {
        final bytes = await _browser.read(path);
        final name = path.split(RegExp(r'[\\/]')).last;
        picked.add(PickedDocument(name: name, bytes: bytes));
      } on Object {
        // Skip unreadable files.
      }
    }
    if (!mounted || picked.isEmpty) return;
    Navigator.of(context).pop(picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text(S.deviceFileBrowser)),
      body: Column(
        children: [
          if (!_granted)
            Expanded(
              child: EmptyState(
                message: _error ?? S.allFilesHelp,
                icon: Icons.lock_outlined,
                actionLabel: S.grantAllFiles,
                onAction: _prepare,
              ),
            )
          else ...[
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  for (final entry in _roots.entries)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(entry.key),
                        selected: _path == entry.value,
                        onSelected: (_) {
                          setState(() {
                            _path = entry.value;
                            _selected.clear();
                          });
                          _load();
                        },
                      ),
                    ),
                ],
              ),
            ),
            if (_path != null)
              ListTile(
                dense: true,
                leading: const Icon(Icons.arrow_upward),
                title: Text(
                  _path!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: _goUp,
              ),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null
                  ? Center(
                      child: Text(
                        _error!,
                        style: TextStyle(color: theme.colorScheme.error),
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
                        final selected = _selected.contains(entry.path);
                        return ListTile(
                          leading: Icon(
                            entry.isDirectory
                                ? Icons.folder_outlined
                                : Icons.insert_drive_file_outlined,
                          ),
                          title: Text(
                            entry.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: entry.isDirectory
                              ? null
                              : Text(Fmt.bytes(entry.size)),
                          trailing: entry.isDirectory
                              ? const Icon(Icons.chevron_right)
                              : Checkbox(
                                  value: selected,
                                  onChanged: (value) => setState(() {
                                    if (value ?? false) {
                                      _selected.add(entry.path);
                                    } else {
                                      _selected.remove(entry.path);
                                    }
                                  }),
                                ),
                          onTap: entry.isDirectory
                              ? () => _openFolder(entry)
                              : () => setState(() {
                                  if (selected) {
                                    _selected.remove(entry.path);
                                  } else {
                                    _selected.add(entry.path);
                                  }
                                }),
                        );
                      },
                    ),
            ),
          ],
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

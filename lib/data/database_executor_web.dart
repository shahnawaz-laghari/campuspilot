import 'package:drift/drift.dart';
// ignore: deprecated_member_use
import 'package:drift/web.dart';

/// Browser executor backed by sql.js (loaded by `web/index.html`).
/// Data lives in browser local storage, so it survives a page reload.
QueryExecutor createFileExecutor() => WebDatabase('campuspilot');

QueryExecutor createMemoryExecutor() => WebDatabase(
  'campuspilot_test_${DateTime.now().microsecondsSinceEpoch}',
);

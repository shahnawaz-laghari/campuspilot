import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    SemesterRows,
    CourseRows,
    GradingCategoryRows,
    TaskRows,
    ClassSlotRows,
    AttendanceRecordRows,
    CampusUpdateRows,
    ExamRows,
    ExamTopicRows,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Opens the on-device database file.
  AppDatabase.file()
    : super(
        LazyDatabase(() async {
          final dir = await getApplicationDocumentsDirectory();
          final file = File(p.join(dir.path, 'campuspilot.sqlite'));
          return NativeDatabase.createInBackground(file);
        }),
      );

  /// In-memory database for tests.
  AppDatabase.memory() : super(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

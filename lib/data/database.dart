import 'package:drift/drift.dart';

import 'database_executor.dart'
    if (dart.library.html) 'database_executor_web.dart';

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
    CourseFolderRows,
    CourseFileRows,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Opens the on-device database file (or browser storage on web).
  AppDatabase.file() : super(createFileExecutor());

  /// In-memory database for tests.
  AppDatabase.memory() : super(createMemoryExecutor());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(courseFolderRows);
        await m.createTable(courseFileRows);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

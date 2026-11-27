import 'package:drift/drift.dart';

import 'database_executor.dart'
    if (dart.library.html) 'database_executor_web.dart';

import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    SemesterRows,
    CourseRows,
    TaskRows,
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
  int get schemaVersion => 3;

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
      if (from < 3) {
        // Legacy tables are no longer used. Dropping them is best-effort so an
        // unusual schema cannot block opening the database.
        for (final table in const [
          'campus_update_rows',
          'attendance_record_rows',
          'class_slot_rows',
          'grading_category_rows',
        ]) {
          try {
            await customStatement('DROP TABLE IF EXISTS $table');
          } on Object {
            // Ignore.
          }
        }
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

import 'package:drift/drift.dart';

class SemesterRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1)();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
}

class CourseRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get semesterId => integer().references(
    SemesterRows,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get name => text().withLength(min: 1)();
  TextColumn get code => text()();
  RealColumn get creditHours => real()();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
}

@TableIndex(name: 'idx_tasks_due', columns: {#dueAt})
@TableIndex(name: 'idx_tasks_course', columns: {#courseId})
@TableIndex(name: 'idx_tasks_status', columns: {#status})
class TaskRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseId => integer().references(
    CourseRows,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get title => text().withLength(min: 1)();
  TextColumn get type => text()();
  DateTimeColumn get dueAt => dateTime()();
  TextColumn get priority => text()();
  TextColumn get status => text()();
  TextColumn get notes => text().nullable()();
  RealColumn get effortHours => real().nullable()();
  BoolColumn get reminderEnabled =>
      boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get completedAt => dateTime().nullable()();
}

class ExamRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseId => integer().references(
    CourseRows,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get taskId => integer().references(
    TaskRows,
    #id,
    onDelete: KeyAction.cascade,
  )();
  DateTimeColumn get dueAt => dateTime()();
  TextColumn get room => text().nullable()();
}

class ExamTopicRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get examId => integer().references(
    ExamRows,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get title => text()();
  BoolColumn get done => boolean().withDefault(const Constant(false))();
}

@TableIndex(name: 'idx_folders_course', columns: {#courseId})
class CourseFolderRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseId => integer().references(
    CourseRows,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get parentId => integer().nullable()();
  TextColumn get name => text().withLength(min: 1)();
  DateTimeColumn get createdAt => dateTime()();
}

@TableIndex(name: 'idx_files_course', columns: {#courseId})
@TableIndex(name: 'idx_files_folder', columns: {#folderId})
class CourseFileRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get courseId => integer().references(
    CourseRows,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get folderId => integer()
      .nullable()
      .references(CourseFolderRows, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text().withLength(min: 1)();
  TextColumn get storedPath => text()();
  IntColumn get sizeBytes => integer()();
  TextColumn get mimeType => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}

/// Reading and writing full backups.
abstract class BackupRepository {
  /// The whole database plus settings as a versioned JSON document.
  Future<String> exportJson();

  /// Replaces the current data with [json].
  ///
  /// Throws `BackupFormatException` when the document is unusable.
  Future<void> importJson(String json);

  /// Tasks as CSV, one row per task.
  Future<String> exportTasksCsv();

  /// Graded items as CSV.
  Future<String> exportGradesCsv();
}

abstract class BackupRepository {
  Future<String> exportJson();

  Future<void> importJson(String json);

  Future<String> exportTasksCsv();
}

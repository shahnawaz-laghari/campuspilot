/// Persists the folder the student granted through Android SAF.
abstract class StorageAccessRepository {
  Future<String?> getTreeUri();

  Future<void> setTreeUri(String? uri);
}

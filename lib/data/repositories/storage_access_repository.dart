import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/repositories/storage_access_repository.dart';

class SharedPrefsStorageAccessRepository implements StorageAccessRepository {
  SharedPrefsStorageAccessRepository(this._prefs);

  final SharedPreferences _prefs;

  static const _key = 'storage.grantedTreeUri';

  @override
  Future<String?> getTreeUri() async => _prefs.getString(_key);

  @override
  Future<void> setTreeUri(String? uri) async {
    if (uri == null) {
      await _prefs.remove(_key);
    } else {
      await _prefs.setString(_key, uri);
    }
  }
}

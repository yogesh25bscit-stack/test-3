/// Abstraction for sensitive local data storage and full user data deletion.
class SecureStorageService {
  SecureStorageService._();

  static final SecureStorageService instance = SecureStorageService._();

  final Map<String, String> _store = {};

  Future<void> write(String key, String value) async {
    _store[key] = value;
  }

  Future<String?> read(String key) async {
    return _store[key];
  }

  Future<void> delete(String key) async {
    _store.remove(key);
  }

  Future<void> deleteAll() async {
    _store.clear();
  }
}

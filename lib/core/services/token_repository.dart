import 'secure_storage_service.dart';

class TokenRepository {
  TokenRepository({required this.secureStorage});

  final SecureStorageService secureStorage;
  String? _memoryToken;

  Future<String?> loadToken() async {
    if (_memoryToken != null) {
      return _memoryToken;
    }
    final stored = await secureStorage.readToken();
    _memoryToken = stored;
    return stored;
  }

  Future<void> saveToken(String token) async {
    _memoryToken = token;
    await secureStorage.writeToken(token);
  }

  Future<void> clearToken() async {
    _memoryToken = null;
    await secureStorage.clearToken();
  }
}

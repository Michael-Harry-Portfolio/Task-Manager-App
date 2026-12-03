import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

static const String _tokenKey = 'auth_token';

// saves jwt after successful login
static Future<void> saveToken(String token) async {
  await _storage.write(
    key:  _tokenKey,
    value: token,
    );
}

// Retrieve jwt for authenticated API requests
static Future<String?> getToken() async {
  return await _storage.read(key: _tokenKey);
}

// deletes jwt when logging out
static Future<void> deleteToken() async {
  await _storage.delete(key: _tokenKey);
}

}
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  static const FlutterSecureStorage _storage =  FlutterSecureStorage();

  static const String _tokenKey = 'auth_token';
  
  // Save JWT token 
static Future<void> saveToken(String token) async {
  await _storage.write(
    key: _tokenKey,
    value: token,
  );
} 

// Retrieve JWT token 

static Future<String?> getToken() async {
  return await _storage.read(key: _tokenKey);
}

//Delete JWT token (logout)
static Future<void> deleteToken() async {
  await _storage.delete(key: _tokenKey);
 }
}
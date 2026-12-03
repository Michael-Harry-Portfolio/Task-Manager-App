import 'dart:convert';
import 'package:task_manager_app/core/services/api_client.dart';
import 'package:task_manager_app/core/services/token_storage.dart';
import 'package:task_manager_app/features/auth/models/user.dart';

class AuthService {
  // Register a new user
static Future<User> register({
  required String email,
  required String password,
  required String displayName,
}) async {
  final response = await ApiClient.post(
    '/auth/register',
    {
      'email': email,
      'password': password,
      'display_name': displayName,
    },
  );

final data = jsonDecode(response.body);

if (response.statusCode == 201) {
  await TokenStorage.saveToken(data['token']);
   return User.fromJson(data['user']);
}

throw Exception(data['message'] ??  'Registration failed');

  }
// Log in an existing user
static Future<User> login({
  required String email,
  required String password,
}) async {
  final response = await ApiClient.post(
    '/auth/login',
    {
      'email': email,
      'password': password,
    },
  );
  final data = jsonDecode(response.body);

if (response.statusCode ==200){
  await TokenStorage.saveToken(data['token']);
  return User.fromJson(data['user']);
}

throw Exception(data['message'] ?? 'Login failed');
}
// currently authenticated user

static Future<User?> getCurrentUser() async {
  try {
    final response = await ApiClient.get('/auth/me');  // sends request to backend endpoint

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return User.fromJson(data['user']);
    }

    await TokenStorage.deleteToken();
    return null ;

  } catch (error){
    return null;
  }

}



//Log out 
static Future<void> logout() async {
  await TokenStorage.deleteToken();
}

}
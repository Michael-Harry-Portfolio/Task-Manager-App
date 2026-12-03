import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:task_manager_app/core/services/token_storage.dart';
import 'package:task_manager_app/core/config/api_config.dart';


class ApiClient {
  // GET request 
  static Future<http.Response> get(String endpoint) async {
    final token = await TokenStorage.getToken();

    return await http.get(
      Uri.parse('${ApiConfig.baseUrl}$endpoint'),
      headers: {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      },
    );
  }
// POST request 

static Future<http.Response> post(
  String endpoint,
  Map<String, dynamic> body,
  ) async {
  final token = await TokenStorage.getToken();

  return await http.post(
  Uri.parse('${ApiConfig.baseUrl}$endpoint'),
  headers: {
  'Content-Type': 'application/json',
  if (token != null) 'Authorization': 'Bearer $token',
  },
  body: jsonEncode(body),
  );
}
}


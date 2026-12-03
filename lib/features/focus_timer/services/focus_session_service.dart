import 'dart:convert';
import 'package:task_manager_app/core/services/api_client.dart';

class FocusSessionService {
  static Future<void> saveSession ({
required int focusMinutes,
 }) async {
  if (focusMinutes < 1 || focusMinutes > 120) {
    throw Exception('Focus duration must be between 1 and 120 minutes.');
  }
  final response = await ApiClient.post(
    '/focus-sessions',
    {
      'focus_minutes': focusMinutes,
    },
  );
if (response.statusCode != 200 && 
response.statusCode != 201) {
  final data = jsonDecode(response.body);

  throw Exception(
    data['message'] ?? 'Failed to save focus session.',
     );
   }
 }
}
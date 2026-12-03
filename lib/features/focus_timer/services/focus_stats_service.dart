import 'dart:convert';

import 'package:task_manager_app/core/services/api_client.dart';

class FocusStatsService {
  static Future<Map<String, int>> getStats() async {
    final response = await ApiClient.get('/focus-sessions/stats'); // sends authenticated GET request to backend

    if (response.statusCode != 200) {
      throw Exception('Failed to retrieve focus statistics.');
    }

    final data = jsonDecode(response.body); // converts JSON response into Dart data e
    final stats = data['stats'];

    return {
      'completed_sessions': stats['completed_sessions'],
      'total_focus_minutes': stats['total_focus_minutes'],
    };
  }
}
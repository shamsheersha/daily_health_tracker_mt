import 'dart:convert';
import 'dart:developer';
import 'package:daily_health_tracker_mt/models/activity_model.dart';
import 'package:daily_health_tracker_mt/models/health_data_model.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  Future<List<HealthDataModel>> fetchHealthData() async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      final List<HealthDataModel> healthData = [];
      final now = DateTime.now();

      for (int i = 6; i >= 0; i--) {
        final date = now.subtract(Duration(days: i));
        final dayOfWeek = date.weekday;

        final baseSteps = dayOfWeek == 6 || dayOfWeek == 7 ? 6000 : 8000;
        final steps = baseSteps + (i * 500) + (dayOfWeek * 100);

        healthData.add(
          HealthDataModel(
            date: '${date.day}/${date.month}',
            steps: steps.toInt(),
            calories: (steps * 0.04).toDouble(),
            activeMinutes: (steps / 100).toInt(),
          ),
        );
      }
      return healthData;
    } catch (e) {
      log('Error fetching health data: $e');
      throw Exception('Failed to load health data: $e');
    }
  }

  Future<List<ActivityModel>> fetchActivities({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/posts?_page=$page&_limit=$limit'),
      );

      if(response.statusCode == 200){
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json)=> ActivityModel.fromJson(json)).toList();
      }else {
        throw Exception('Failed to load activities');
      }
    } catch (e) {
      log('Error fetching activities: $e');
      throw Exception('Failed to load activities: $e');
    }
  }

   Future<Map<String, dynamic>> fetchUserProfile(int userId) async {
    try {
      final response = await http.get(
        Uri.parse('https://reqres.in/api/users/$userId'),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return jsonData['data'];
      } else {
        throw Exception('Failed to load user profile');
      }
    } catch (e) {
      log('Error fetching user profile: $e');
      throw Exception('Failed to load user profile: $e');
    }
  }
}

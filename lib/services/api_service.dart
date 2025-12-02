import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/activity.dart';

class ApiService {
  final String baseUrl;
  ApiService({required this.baseUrl});

  Future<void> addActivity(Activity activity) async {
    final response = await http.post(
      Uri.parse('$baseUrl/activities'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(activity.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to save activity');
    }
  }

  Future<List<Activity>> getActivities() async {
    final response = await http.get(Uri.parse('$baseUrl/activities'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return data.map((json) => Activity.fromJson(json)).toList();
    } else {
      throw Exception('Failed to fetch activities');
    }
  }

  Future<void> deleteActivity(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/activities/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete activity');
    }
  }
}

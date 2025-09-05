import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Use 10.0.2.2 for Android emulator, or your PC's local IP for real devices
  static const String baseUrl = "http://10.0.2.2:5000";

  // Login
  static Future<Map<String, dynamic>> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"username": username, "password": password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to login: ${response.statusCode}');
    }
  }

  // Get Quotes
  static Future<List<dynamic>> getQuotes() async {
    final response = await http.get(
      Uri.parse('$baseUrl/quotes'),
      headers: {"Content-Type": "application/json"}, // optional but safe
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to fetch quotes: ${response.statusCode}');
    }
  }
}

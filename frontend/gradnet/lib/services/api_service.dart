import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // 🔗 Backend base URL (will change later)
  static const String baseUrl = 'http://localhost:3000';

  // 🔐 LOGIN API
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    return _handleResponse(response);
  }

  // 📝 REGISTER API
  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String department,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
        'department': department,
      }),
    );

    return _handleResponse(response);
  }

  // 🧠 COMMON RESPONSE HANDLER
  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        jsonDecode(response.body)['message'] ?? 'Something went wrong',
      );
    }
  }
}

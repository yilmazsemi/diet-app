import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Android emülatör için bilgisayarın localhost'u
  static const String baseUrl = 'http://10.0.2.2:3000/api';

  static Future<http.Response> get(String endpoint, {String? token}) {
    return http.get(
      Uri.parse('$baseUrl$endpoint'),
      headers: {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      },
    );
  }

  static Future<http.Response> post(
    String endpoint,
    Map<String, dynamic> body, {
    String? token,
  }) {
    return http.post(
      Uri.parse('$baseUrl$endpoint'),
      headers: {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      },
      body: jsonEncode(body),
    );
  }
}

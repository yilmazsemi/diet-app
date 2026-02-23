import 'dart:convert';
import 'package:frontend/services/api_service.dart';

class AuthService {
  // Singleton pattern (isteğe bağlı)
  AuthService._privateConstructor();
  static final AuthService instance = AuthService._privateConstructor();

  // Register
  Future<Map<String, dynamic>> register(String email, String password) async {
    try {
      final response = await ApiService.post('/register', {
        'email': email,
        'password': password,
      });

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': data['message'] ?? 'Kayıt başarılı',
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Kayıt başarısız',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Sunucuya bağlanılamıyor'};
    }
  }

  // Login
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await ApiService.post('/login', {
        'email': email,
        'password': password,
      });

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // Eğer backend JWT veya token gönderiyorsa burada alabiliriz
        final token = data['token'];
        return {
          'success': true,
          'token': token,
          'message': data['message'] ?? 'Giriş başarılı',
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Email veya şifre hatalı',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Sunucuya bağlanılamıyor'};
    }
  }

  // Logout (backend varsa)
  Future<void> logout() async {
    // Eğer backend’de logout endpoint varsa çağrılabilir
    // Token temizleme işlemleri burada yapılabilir
  }
}

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_applogin/models/api_requests.dart';
// ignore: unused_import
import 'package:flutter_applogin/models/user_model.dart';

class ApiService {
  // غير هذا الرابط برابط API الخاص بك
  static const String baseUrl = "https://hypocoristic-camdyn-unmotile.ngrok-free.dev/api"; // مثال
  static const int timeoutSeconds = 30;

  static Future<Map<String, dynamic>> _makeRequest({
    required String endpoint,
    required String method,
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl/$endpoint');
      final headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }

      http.Response response;

      switch (method.toUpperCase()) {
        case 'POST':
          response = await http.post(
            uri,
            headers: headers,
            body: jsonEncode(body),
          ).timeout(const Duration(seconds: timeoutSeconds));
          break;
        case 'GET':
          response = await http.get(
            uri,
            headers: headers,
          ).timeout(const Duration(seconds: timeoutSeconds));
          break;
        default:
          throw Exception('Method not supported');
      }

      final responseData = jsonDecode(response.body);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return {
          'success': true,
          'data': responseData,
          'message': responseData['message'] ?? 'Success',
        };
      } else {
        return {
          'success': false,
          'message': responseData['message'] ?? 'An error occurred',
          'error': responseData['errors'] ?? 'Unknown error',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Connection error: ${e.toString()}',
      };
    }
  }

  // تسجيل الدخول
  static Future<Map<String, dynamic>> login(LoginRequest request) async {
    return await _makeRequest(
      endpoint: 'auth/login',
      method: 'POST',
      body: request.toJson(),
    );
  }

  // تسجيل مستخدم جديد
  static Future<Map<String, dynamic>> register(RegisterRequest request) async {
    return await _makeRequest(
      endpoint: 'auth/register',
      method: 'POST',
      body: request.toJson(),
    );
  }

  // إعادة تعيين كلمة المرور
  static Future<Map<String, dynamic>> resetPassword(ResetPasswordRequest request) async {
    return await _makeRequest(
      endpoint: 'auth/reset-password',
      method: 'POST',
      body: request.toJson(),
    );
  }

  // التحقق من التوكن
  static Future<Map<String, dynamic>> verifyToken(String token) async {
    return await _makeRequest(
      endpoint: 'auth/verify',
      method: 'GET',
      token: token,
    );
  }
}
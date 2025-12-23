import 'package:flutter/material.dart';
import 'package:flutter_applogin/models/user_model.dart';
import 'package:flutter_applogin/services/api_service.dart';
import 'package:flutter_applogin/services/auth_service.dart';
import 'package:flutter_applogin/models/api_requests.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isLoggedIn = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _isLoggedIn;

  AuthProvider() {
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    _isLoggedIn = await AuthService.isLoggedIn();
    if (_isLoggedIn) {
      final userData = await AuthService.getUserData();
      if (userData != null) {
        _user = User.fromJson(userData);
      }
    }
    notifyListeners();
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await ApiService.login(
        LoginRequest(email: email, password: password),
      );

      if (result['success'] == true) {
        final userData = result['data'];
        _user = User.fromJson(userData);
        await AuthService.saveToken(_user!.token ?? '');
        await AuthService.saveUserData(userData);
        _isLoggedIn = true;
        return {'success': true, 'message': 'Login successful'};
      } else {
        _errorMessage = result['message'];
        return {'success': false, 'message': result['message']};
      }
    } catch (e) {
      _errorMessage = e.toString();
      return {'success': false, 'message': e.toString()};
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ====== التعديل المهم هنا ======
  Future<Map<String, dynamic>> register(
    String firstName,
    String lastName,
    String email,
    String phone,
    String password,
    String confirmPassword, // باراميتر جديد
    bool agreeToTerms, // باراميتر جديد
    bool isAbove18, // باراميتر جديد
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await ApiService.register(
        RegisterRequest(
          firstName: firstName,
          lastName: lastName,
          email: email,
          phoneNumber: phone, // استخدام phoneNumber بدلاً من phone
          password: password,
          confirmPassword: confirmPassword, // إضافة
          agreeToTerms: agreeToTerms, // إضافة
          isAbove18: isAbove18, // إضافة
        ),
      );

      if (result['success'] == true) {
        return {'success': true, 'message': 'Registration successful'};
      } else {
        _errorMessage = result['message'];
        return {'success': false, 'message': result['message']};
      }
    } catch (e) {
      _errorMessage = e.toString();
      return {'success': false, 'message': e.toString()};
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> resetPassword(String email) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await ApiService.resetPassword(
        ResetPasswordRequest(email: email),
      );

      if (result['success'] == true) {
        return {'success': true, 'message': 'Reset email sent successfully'};
      } else {
        _errorMessage = result['message'];
        return {'success': false, 'message': result['message']};
      }
    } catch (e) {
      _errorMessage = e.toString();
      return {'success': false, 'message': e.toString()};
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await AuthService.clearAll();
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
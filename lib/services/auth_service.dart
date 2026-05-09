import 'package:dio/dio.dart';
import 'api_client.dart';

class AuthService {
  // ── Login ───────────────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await ApiClient.post('/auth/login/', {
        'email': email,
        'password': password,
      });

      final data = response.data;

      // Save tokens securely
      await ApiClient.saveTokens(
        access: data['access'],
        refresh: data['refresh'],
      );

      return {'success': true, 'user': data['user']};
    } on DioException catch (e) {
      return {
        'success': false,
        'message': _parseError(e),
      };
    }
  }

  // ── Register ────────────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String committee,
    required String track,
    required String role,
  }) async {
    try {
      final response = await ApiClient.post('/auth/register/', {
        'full_name': '$firstName $lastName',
        'email': email,
        'password': password,
        'committee': committee,
        'track': track,
        'role': role,
      });

      final data = response.data;

      // Save tokens if backend returns them on register
      if (data['access'] != null && data['refresh'] != null) {
        await ApiClient.saveTokens(
          access: data['access'],
          refresh: data['refresh'],
        );
      }

      return {'success': true, 'user': data['user']};
    } on DioException catch (e) {
      return {
        'success': false,
        'message': _parseError(e),
      };
    }
  }

  // ── Logout ──────────────────────────────────────────────────────────────
  static Future<void> logout() async {
    await ApiClient.clearTokens();
  }

  // ── Check if logged in ──────────────────────────────────────────────────
  static Future<bool> isLoggedIn() async {
    return await ApiClient.hasToken();
  }

  // ── Error Parser ────────────────────────────────────────────────────────
  static String _parseError(DioException e) {
    if (e.response?.data != null) {
      final data = e.response!.data;
      if (data is Map) {
        // Return first error message from backend
        final firstKey = data.keys.first;
        final value = data[firstKey];
        if (value is List) return value.first.toString();
        return value.toString();
      }
    }
    switch (e.response?.statusCode) {
      case 400: return 'Invalid credentials. Please check your input.';
      case 401: return 'Unauthorized. Please login again.';
      case 404: return 'User not found.';
      case 500: return 'Server error. Please try again later.';
      default:  return 'Connection failed. Check your internet.';
    }
  }
}

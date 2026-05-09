import 'package:dio/dio.dart';
import 'api_client.dart';

class UserService {
  // ── Get current user profile ────────────────────────────────────────────
  static Future<Map<String, dynamic>> getProfile() async {
    try {
      final response = await ApiClient.get('/users/profile/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Get all users ───────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> getAllUsers() async {
    try {
      final response = await ApiClient.get('/users/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Get all roles ───────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> getRoles() async {
    try {
      final response = await ApiClient.get('/users/roles/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Update user role ────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> updateRole({
    required int userId,
    required int roleId,
  }) async {
    try {
      final response = await ApiClient.patch(
        '/users/$userId/role/',
        {'role_id': roleId},
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  static String _parseError(DioException e) {
    switch (e.response?.statusCode) {
      case 401: return 'Session expired. Please login again.';
      case 403: return 'You do not have permission.';
      case 404: return 'User not found.';
      case 500: return 'Server error. Please try again later.';
      default:  return 'Connection failed. Check your internet.';
    }
  }
}

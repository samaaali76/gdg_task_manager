import 'package:dio/dio.dart';
import 'api_client.dart';

class CommitteeService {
  // ── Get all committees ──────────────────────────────────────────────────
  static Future<Map<String, dynamic>> getCommittees() async {
    try {
      final response = await ApiClient.get('/committees/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Get single committee ────────────────────────────────────────────────
  static Future<Map<String, dynamic>> getCommittee(int committeeId) async {
    try {
      final response = await ApiClient.get('/committees/$committeeId/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Create committee ────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> createCommittee({
    required String name,
  }) async {
    try {
      final response = await ApiClient.post('/committees/', {
        'committee_name': name,
      });
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Add member to committee ─────────────────────────────────────────────
  static Future<Map<String, dynamic>> addMember({
    required int committeeId,
    required int userId,
  }) async {
    try {
      final response = await ApiClient.post(
        '/committees/$committeeId/members/',
        {'user_id': userId},
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Get dashboard stats ─────────────────────────────────────────────────
  static Future<Map<String, dynamic>> getDashboard() async {
    try {
      final response = await ApiClient.get('/dashboard/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  static String _parseError(DioException e) {
    switch (e.response?.statusCode) {
      case 401: return 'Session expired. Please login again.';
      case 403: return 'You do not have permission.';
      case 404: return 'Committee not found.';
      case 500: return 'Server error. Please try again later.';
      default:  return 'Connection failed. Check your internet.';
    }
  }
}

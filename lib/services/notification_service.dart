import 'dart:async';
import 'package:dio/dio.dart';
import 'api_client.dart';

class NotificationService {
  static Timer? _pollingTimer;

  // ── Get all notifications ───────────────────────────────────────────────
  static Future<Map<String, dynamic>> getNotifications() async {
    try {
      final response = await ApiClient.get('/notifications/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Mark single notification as read ───────────────────────────────────
  static Future<Map<String, dynamic>> markAsRead(int notificationId) async {
    try {
      final response = await ApiClient.patch(
        '/notifications/$notificationId/mark-read/',
        {},
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Mark all notifications as read ──────────────────────────────────────
  static Future<Map<String, dynamic>> markAllAsRead() async {
    try {
      final response = await ApiClient.patch(
        '/notifications/mark-all-read/',
        {},
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Poll for new updates every 30 seconds ───────────────────────────────
  static void startPolling(Function(dynamic) onNewData) {
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(
      const Duration(seconds: 30),
          (_) async {
        try {
          final response = await ApiClient.get('/notifications/updates-feed/');
          onNewData(response.data);
        } catch (_) {
          // Silently fail — polling should not crash the app
        }
      },
    );
  }

  // ── Stop polling (call on logout or dispose) ────────────────────────────
  static void stopPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = null;
  }

  static String _parseError(DioException e) {
    switch (e.response?.statusCode) {
      case 401: return 'Session expired. Please login again.';
      case 500: return 'Server error. Please try again later.';
      default:  return 'Connection failed. Check your internet.';
    }
  }
}

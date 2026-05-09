import 'package:dio/dio.dart';
import 'api_client.dart';

class TaskService {
  // ── Get all tasks for current user ──────────────────────────────────────
  static Future<Map<String, dynamic>> getTasks() async {
    try {
      final response = await ApiClient.get('/tasks/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Get single task detail ──────────────────────────────────────────────
  static Future<Map<String, dynamic>> getTaskDetail(int taskId) async {
    try {
      final response = await ApiClient.get('/tasks/$taskId/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Create new task ─────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> createTask({
    required String title,
    required String description,
    required int assignedTo,
    required int committeeId,
    int? trackId,
    required String priority,
    DateTime? deadline,
  }) async {
    try {
      final response = await ApiClient.post('/tasks/', {
        'title': title,
        'description': description,
        'assigned_to': assignedTo,
        'committee_id': committeeId,
        if (trackId != null) 'track_id': trackId,
        'priority': priority,
        if (deadline != null) 'deadline': deadline.toIso8601String(),
      });
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Update task status ──────────────────────────────────────────────────
  static Future<Map<String, dynamic>> updateTaskStatus({
    required int taskId,
    required int statusId,
  }) async {
    try {
      final response = await ApiClient.patch(
        '/tasks/$taskId/status/',
        {'status_id': statusId},
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Assign task to user ─────────────────────────────────────────────────
  static Future<Map<String, dynamic>> assignTask({
    required int taskId,
    required int userId,
  }) async {
    try {
      final response = await ApiClient.post(
        '/tasks/$taskId/assign/',
        {'user_id': userId},
      );
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Get task history/logs ───────────────────────────────────────────────
  static Future<Map<String, dynamic>> getTaskHistory(int taskId) async {
    try {
      final response = await ApiClient.get('/tasks/$taskId/history/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Get task comments ───────────────────────────────────────────────────
  static Future<Map<String, dynamic>> getTaskComments(int taskId) async {
    try {
      final response = await ApiClient.get('/tasks/$taskId/comments/');
      return {'success': true, 'data': response.data};
    } on DioException catch (e) {
      return {'success': false, 'message': _parseError(e)};
    }
  }

  // ── Post a comment ──────────────────────────────────────────────────────
  static Future<Map<String, dynamic>> postComment({
    required int taskId,
    required String comment,
  }) async {
    try {
      final response = await ApiClient.post(
        '/tasks/$taskId/comments/',
        {'comment': comment},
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
      case 404: return 'Task not found.';
      case 500: return 'Server error. Please try again later.';
      default:  return 'Connection failed. Check your internet.';
    }
  }
}

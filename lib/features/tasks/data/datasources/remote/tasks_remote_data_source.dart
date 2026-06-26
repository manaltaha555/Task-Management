import 'package:task_manager/core/utils/logger.dart';
import 'package:task_manager/features/tasks/data/models/priority.dart';
import 'package:task_manager/features/tasks/data/models/status.dart';
import 'package:task_manager/services/api_service.dart';
import '../../models/task_model.dart';

class TasksRemoteDataSource {
  final ApiService apiService;

  TasksRemoteDataSource({required this.apiService});

  Future<List<TaskModel>> getProjectTasks(int projectId) async {
    final response = await apiService.dio.get('/projects/$projectId/tasks');
    final list = response.data['data']['tasks'] as List<dynamic>;
    return list
        .map((item) => TaskModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<TaskModel> createTask({
    required int projectId,
    required String title,
    required Status status,
    required Priority priority,
  }) async {
    try {
      final response = await apiService.dio.post(
        '/projects/$projectId/tasks',
        data: {
          'title': title,
          'status': status.toJson(),
          'priority': priority.toJson(),
        },
      );
      return TaskModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } catch (e, stackTrace) {
      LoggerService.logError("failed to get tasks", e, stackTrace);
      rethrow;
    }
  }

  Future<TaskModel> toggleTask(int taskId, String status) async {
    try {
      final response = await apiService.dio.patch('/tasks/$taskId/Status', data: {'status': status},);
      return TaskModel.fromJson(response.data["data"] as Map<String, dynamic>);
    } catch (e, stackTrace) {
      LoggerService.logError("failed to get tasks", e, stackTrace);
      rethrow;
    }
  }

  Future<void> deleteTask(int taskId) async {
  try {
    await apiService.dio.delete('/tasks/$taskId');
  } catch (e, stackTrace) {
    LoggerService.logError("failed to delete task", e, stackTrace);
    rethrow;
  }
}
}

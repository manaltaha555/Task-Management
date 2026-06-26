import 'package:task_manager/features/tasks/data/models/priority.dart';
import 'package:task_manager/features/tasks/data/models/status.dart';
import 'package:task_manager/features/tasks/domain/entities/task_entity.dart';

abstract class TaskRepository {
  Future<List<TaskEntity>> getProjectTasks(int projectId);

  Future<TaskEntity> createTask({
    required int projectId,
    required String title,
    required Status status,
    required Priority priority,
  });

  Future<TaskEntity> toggleTask({
    required int taskId,
    required int projectId,
    required Status status,
  });
  Future<int> deleteTask({required int taskId, required int projectId});
}

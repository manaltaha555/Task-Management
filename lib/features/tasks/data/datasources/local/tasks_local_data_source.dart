import 'package:task_manager/features/tasks/domain/entities/task_entity.dart';
import 'package:task_manager/services/hive_service.dart';
import '../../models/task_model.dart';

class TasksLocalDataSource {
  final HiveService hiveService;

  TasksLocalDataSource({required this.hiveService});

  static String _boxName(int projectId) => 'tasks_project_$projectId';

  Future<void> cacheProjectTasks(int projectId, List<TaskEntity> tasks) async {
    final taskModels = tasks.map(TaskModel.fromEntity).toList();
    await hiveService.put<List<TaskModel>>(
      _boxName(projectId),
      'tasks',
      taskModels,
    );
  }

  Future<List<TaskEntity>> getCachedProjectTasks(int projectId) async {
    final raw = await hiveService.get<List<dynamic>>(
      _boxName(projectId),
      'tasks',
    );
    if (raw == null) return [];
    return raw
        .cast<TaskModel>()
        .map((taskModel) => taskModel.toEntity())
        .toList();
  }

  Future<void> cacheCreatedTask(int projectId, TaskEntity task) async {
    final existing = await getCachedProjectTasks(projectId);
    await cacheProjectTasks(projectId, [...existing, task]);
  }

  Future<void> cacheUpdatedTask(int projectId, TaskEntity updatedTask) async {
    final existing = await getCachedProjectTasks(projectId);
    final updated = existing
        .map((t) => t.id == updatedTask.id ? updatedTask : t)
        .toList();
    await cacheProjectTasks(projectId, updated);
  }

  Future<void> deleteTask(int projectId, int taskId) async {
    final existing = await getCachedProjectTasks(projectId);
    final updated = existing.where((t) => t.id != taskId).toList();
    await cacheProjectTasks(projectId, updated);
  }

  Future<void> deleteAllTasksOfProject(int projectId) async {
    await hiveService.deleteBox(_boxName(projectId));
  }
}

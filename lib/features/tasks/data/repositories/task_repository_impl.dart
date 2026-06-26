import 'package:task_manager/core/utils/logger.dart';
import 'package:task_manager/features/tasks/data/datasources/local/tasks_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/remote/tasks_remote_data_source.dart';
import 'package:task_manager/features/tasks/data/models/priority.dart';
import 'package:task_manager/features/tasks/data/models/status.dart';
import 'package:task_manager/features/tasks/domain/entities/task_entity.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TasksRemoteDataSource remoteDataSource;
  final TasksLocalDataSource localDataSource;

  TaskRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<TaskEntity>> getProjectTasks(int projectId) async {
    LoggerService.logInfo('Fetching tasks for project $projectId');
    try {
      final taskModels = await remoteDataSource.getProjectTasks(projectId);
      final tasks = taskModels.map((m) => m.toEntity()).toList();
      await localDataSource.cacheProjectTasks(projectId, tasks);
      LoggerService.logInfo(
        'Fetched ${tasks.length} tasks for project $projectId',
      );
      return tasks;
    } catch (error, stackTrace) {
      LoggerService.logWarning(
        'Failed to fetch tasks for project $projectId, falling back to cache: $error',
      );
      LoggerService.logError('Task fetch error', error, stackTrace);
      return localDataSource.getCachedProjectTasks(projectId);
    }
  }

  @override
  Future<TaskEntity> createTask({
    required int projectId,
    required String title,
    required Status status,
    required Priority priority,
  }) async {
    LoggerService.logInfo(
      'Creating task for project $projectId: title="$title", status=${status.name}, priority=${priority.name}',
    );
    try {
      final taskModel = await remoteDataSource.createTask(
        projectId: projectId,
        title: title,
        status: status,
        priority: priority,
      );
      final task = taskModel.toEntity();
      await localDataSource.cacheCreatedTask(projectId, task);
      LoggerService.logInfo('Created task ${task.id} for project $projectId');
      return task;
    } catch (error, stackTrace) {
      LoggerService.logError(
        'Failed to create task for project $projectId',
        error,
        stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<TaskEntity> toggleTask({
    required int taskId,
    required int projectId,
    required Status status,
  }) async {
    LoggerService.logInfo(
      'Toggling task status for task $taskId in project $projectId',
    );
    try {
      final targetedStatus = status.next;
      final taskModel = await remoteDataSource.toggleTask(
        taskId,
        targetedStatus.toJson(),
      );
      final task = taskModel.toEntity();
      await localDataSource.cacheUpdatedTask(projectId, task);
      LoggerService.logInfo('Updated task ${task.id} for project $projectId');
      return task;
    } catch (error, stackTrace) {
      LoggerService.logError(
        'Failed to toggle task $taskId in project $projectId',
        error,
        stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<int> deleteTask({required int taskId, required int projectId}) async {
    try {
      await remoteDataSource.deleteTask(taskId);
      await localDataSource.deleteTask(projectId, taskId);
      return taskId;
    } catch (e) {
      rethrow;
    }
  }
}

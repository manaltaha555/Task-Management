import '../../domain/entities/task_entity.dart';
enum TaskOperation{create, update, delete}
abstract class TaskState {}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskLoaded extends TaskState {
  final int projectId;
  final List<TaskEntity> tasks;

  TaskLoaded({
    required this.projectId,
    required this.tasks,
  });
}

class TaskActionLoading extends TaskState {
  final int projectId;
  final List<TaskEntity> tasks;
  final TaskOperation operation;

  TaskActionLoading({
    required this.projectId,
    required this.tasks,
    this.operation = TaskOperation.create,
  });
}

class TaskActionSuccess extends TaskState {
  final int projectId;
  final List<TaskEntity> tasks;
  final TaskOperation operation;
  final bool isFromCache;

  TaskActionSuccess({
    required this.projectId,
    required this.tasks,
    this.operation = TaskOperation.create,
    this.isFromCache = false,
  });
}

class TaskError extends TaskState {
  final String message;

  TaskError({required this.message});
}
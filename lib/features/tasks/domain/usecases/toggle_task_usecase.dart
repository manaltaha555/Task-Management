import 'package:task_manager/features/tasks/data/models/status.dart';

import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class ToggleTaskUseCase {
  final TaskRepository repository;
  ToggleTaskUseCase({required this.repository});

  Future<TaskEntity> call(int taskId, int projectId, Status status) =>
      repository.toggleTask(taskId: taskId, projectId: projectId, status: status);
}
import 'package:task_manager/features/tasks/data/models/priority.dart';
import 'package:task_manager/features/tasks/data/models/status.dart';
import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class AddTaskUseCase {
  final TaskRepository repository;

  AddTaskUseCase({required this.repository});

  Future<TaskEntity> call(
    int projectId,
    String title,
    Status status,
    Priority priority,
  ) async {
    return await repository.createTask(
      projectId: projectId,
      title: title,
      status: status,
      priority: priority,
    );
  }
}

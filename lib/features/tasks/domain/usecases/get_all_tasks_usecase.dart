// get_project_tasks_use_case.dart
import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class GetProjectTasksUseCase {
  final TaskRepository repository;
  GetProjectTasksUseCase({required this.repository});

  Future<List<TaskEntity>> call(int projectId) =>
      repository.getProjectTasks(projectId);
}
import '../repositories/task_repository.dart';

class DeleteTaskUseCase {
  final TaskRepository repository;

  DeleteTaskUseCase({required this.repository});

  Future<int> call({required int projectId, required int taskId}) async {
    return await repository.deleteTask(projectId: projectId, taskId: taskId);
  }
}

import '../repositories/project_repository.dart';

class DeleteProjectUseCase {
  final ProjectRepository repository;

  DeleteProjectUseCase({required this.repository});

  Future<int> call(
    int projectId,
  ) async {
    return await repository.deleteProject(
      projectId: projectId,
    );
  }
}

import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class CreateProjectUseCase {
  final ProjectRepository repository;

  CreateProjectUseCase({required this.repository});

  Future<ProjectEntity> call({
    required String title,
    required String description,
  }) => repository.createProject(
        title: title,
        description: description,
      );
}

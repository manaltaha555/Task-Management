import 'package:task_manager/features/tasks/domain/entities/project_entity.dart';

abstract class ProjectRepository {
  Future<List<ProjectEntity>> getProjects();

  Future<ProjectEntity> createProject({
    required String title,
    required String description,
  });
  Future<int> deleteProject({required int projectId});
}

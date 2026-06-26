import 'package:task_manager/core/constants/app_constants.dart';
import 'package:task_manager/features/tasks/domain/entities/project_entity.dart';
import 'package:task_manager/services/hive_service.dart';
import '../../models/project_model.dart';

class ProjectsLocalDataSource {
  final HiveService hiveService;

  ProjectsLocalDataSource({required this.hiveService});

  

  Future<void> cacheProjects(List<ProjectEntity> projects) async {
    final jsonList = projects
        .map((p) => ProjectModel.fromEntity(p).toJson())
        .toList();

    await hiveService.put<List<Map<String, dynamic>>>(
      AppConstants.projectsBox,
      AppConstants.projectsKey,
      jsonList,
    );
  }

  Future<List<ProjectEntity>> getCachedProjects() async {
    final raw = await hiveService.get<List<dynamic>>(AppConstants.projectsBox, AppConstants.projectsKey);

    if (raw == null) return [];

    return raw
        .cast<Map<dynamic, dynamic>>()
        .map(
          (json) => ProjectModel.fromJson(
            Map<String, dynamic>.from(json),
          ).toEntity(),
        )
        .toList();
  }

  Future<void> cacheCreatedProject(ProjectEntity project) async {
    final existing = await getCachedProjects();
    await cacheProjects([...existing, project]);
  }

  Future<void> deleteProject(int projectId) async {
    final existing = await getCachedProjects();

    final updated =
        existing.where((project) => project.id != projectId).toList();

    await cacheProjects(updated);
  }
}
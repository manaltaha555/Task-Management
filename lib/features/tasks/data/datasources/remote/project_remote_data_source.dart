import 'package:task_manager/core/utils/logger.dart';
import 'package:task_manager/features/tasks/data/models/project_model.dart';
import 'package:task_manager/services/api_service.dart';

class ProjectsRemoteDataSource {
  final ApiService apiService;

  ProjectsRemoteDataSource({required this.apiService});

  Future<List<ProjectModel>> getProjects() async {
    try {
      LoggerService.logInfo("getting the projects");
      final response = await apiService.dio.get('/projects');
      LoggerService.logInfo("list of projects data: ${response.data}");

      final list = response.data["data"] as List<dynamic>;

      return list
          .map((item) => ProjectModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e, stackTrace) {
      LoggerService.logError("failed to get projects", e, stackTrace);
      rethrow;
    }
  }

  Future<ProjectModel> createProject({
    required String title,
    required String description,
  }) async {
    try {
      final response = await apiService.dio.post(
        '/projects',
        data: {'title': title, 'description': description},
      );
      return ProjectModel.fromJson(
        response.data["data"] as Map<String, dynamic>,
      );
    } catch (e, stackTrace) {
      LoggerService.logError("failed to create project", e, stackTrace);
      rethrow;
    }
  }
  Future<void> deleteProject(int projectId) async {
  try {
    await apiService.dio.delete('/projects/$projectId');
  } catch (e, stackTrace) {
    LoggerService.logError("failed to delete task", e, stackTrace);
    rethrow;
  }
}
}

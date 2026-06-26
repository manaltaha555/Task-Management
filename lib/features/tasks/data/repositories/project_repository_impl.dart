import 'package:task_manager/features/tasks/data/datasources/local/projects_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/local/tasks_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/remote/project_remote_data_source.dart';
import 'package:task_manager/features/tasks/domain/entities/project_entity.dart';
import 'package:task_manager/features/tasks/domain/repositories/project_repository.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectsRemoteDataSource remoteDataSource;
  final ProjectsLocalDataSource localDataSource;
  final TasksLocalDataSource tasksLocalDataSource;

  ProjectRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.tasksLocalDataSource
  });

  @override
  Future<List<ProjectEntity>> getProjects() async {
    try {
      final projectModels = await remoteDataSource.getProjects();
      final projects = projectModels.map((m) => m.toEntity()).toList();
      await localDataSource.cacheProjects(projects);
      return projects;
    } catch (_) {
      return localDataSource.getCachedProjects();
    }
  }

  @override
  Future<ProjectEntity> createProject({
    required String title,
    required String description,
  }) async {
    final projectModel = await remoteDataSource.createProject(
      title: title,
      description: description,
    );
    final project = projectModel.toEntity();
    await localDataSource.cacheCreatedProject(project);
    return project;
  }

  @override
  Future<int> deleteProject({required int projectId}) async {
    try {
      await remoteDataSource.deleteProject(projectId);
      await localDataSource.deleteProject(projectId);
      await tasksLocalDataSource.deleteAllTasksOfProject(projectId);
      return projectId;
    } catch (e) {
      rethrow;
    }
  }


}

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/usecases/create_project_usecase.dart';
import '../../domain/usecases/delete_project_usecase.dart';
import '../../domain/usecases/get_projects_usecase.dart';
import 'project_state.dart';

class ProjectCubit extends Cubit<ProjectState> {
  final GetProjectsUseCase getProjectsUseCase;
  final CreateProjectUseCase createProjectUseCase;
  final DeleteProjectUseCase deleteProjectUseCase;

  ProjectCubit({
    required this.getProjectsUseCase,
    required this.createProjectUseCase,
    required this.deleteProjectUseCase,
  }) : super(ProjectInitial());

  Future<void> getProjects() async {
    emit(ProjectLoading());

    try {
      final projects = await getProjectsUseCase.call();
      emit(ProjectLoaded(projects: projects));
    } catch (error) {
      emit(ProjectError(message: "Failed to get projects"));
    }
  }

  Future<void> createProject(String title, String description) async {
    final currentState = state;

    if (currentState is ProjectLoaded) {
      emit(
        ProjectActionLoading(
          projects: currentState.projects,
          operation: ProjectOperation.create,
        ),
      );
    }

    try {
      final project = await createProjectUseCase.call(
        title: title,
        description: description,
      );

      final previousProjects = currentState is ProjectLoaded
          ? currentState.projects
          : <ProjectEntity>[];

      final updatedProjects = [project, ...previousProjects];

      emit(
        ProjectActionSuccess(
          projects: updatedProjects,
          operation: ProjectOperation.create,
        ),
      );

      emit(ProjectLoaded(projects: updatedProjects));
    } catch (error) {
      emit(ProjectError(message: "Failed to create project"));
    }
  }

  Future<void> deleteProject(int projectId) async {
    final currentState = state;

    if (currentState is! ProjectLoaded) return;

    final previousProjects = currentState.projects;

    emit(
      ProjectActionLoading(
        projects: previousProjects,
        operation: ProjectOperation.delete
      ),
    );

    try {
      await deleteProjectUseCase.call(projectId);

      final updatedProjects = previousProjects
          .where((project) => project.id != projectId)
          .toList();

      emit(
        ProjectActionSuccess(
          projects: updatedProjects,
          operation: ProjectOperation.delete
        ),
      );

      emit(ProjectLoaded(projects: updatedProjects));
    } catch (error) {
      emit(ProjectError(message: "Failed to delete project"));

      emit(ProjectLoaded(projects: previousProjects));
    }
  }
}
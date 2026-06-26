import '../../domain/entities/project_entity.dart';
enum ProjectOperation {create, delete}
abstract class ProjectState {}

class ProjectInitial extends ProjectState {}

class ProjectLoading extends ProjectState {}

class ProjectLoaded extends ProjectState {
  final List<ProjectEntity> projects;

  ProjectLoaded({required this.projects});
}

class ProjectActionLoading extends ProjectState {
  final List<ProjectEntity> projects;
  final ProjectOperation operation;

  ProjectActionLoading({
    required this.projects,
    this.operation = ProjectOperation.create,
  });
}

class ProjectActionSuccess extends ProjectState {
  final List<ProjectEntity> projects;
  final ProjectOperation operation;

  ProjectActionSuccess({
    required this.projects,
    this.operation = ProjectOperation.create,
  });
}

class ProjectError extends ProjectState {
  final String message;

  ProjectError({required this.message});
}

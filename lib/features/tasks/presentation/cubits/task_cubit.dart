import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/features/tasks/data/models/priority.dart';
import 'package:task_manager/features/tasks/data/models/status.dart';
import 'package:task_manager/features/tasks/domain/usecases/delete_task_usecase.dart';
import 'package:task_manager/features/tasks/domain/usecases/get_all_tasks_usecase.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/usecases/add_task_usecase.dart';
import '../../domain/usecases/toggle_task_usecase.dart';
import 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  final GetProjectTasksUseCase getProjectTasksUseCase;
  final AddTaskUseCase addTaskUseCase;
  final ToggleTaskUseCase toggleTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;

  TaskCubit({
    required this.getProjectTasksUseCase,
    required this.addTaskUseCase,
    required this.toggleTaskUseCase,
    required this.deleteTaskUseCase,
  }) : super(TaskInitial());

  Future<void> getTasks(int projectId) async {
    emit(TaskLoading());
    try {
      final tasks = await getProjectTasksUseCase.call(projectId);
      emit(TaskLoaded(projectId: projectId, tasks: tasks));
    } catch (error) {
      emit(TaskError(message: error.toString()));
    }
  }

  List<TaskEntity> _extractTasks(TaskState state) {
    return switch (state) {
      TaskLoaded(:final tasks) => tasks,
      TaskActionLoading(:final tasks) => tasks,
      TaskActionSuccess(:final tasks) => tasks,
      _ => <TaskEntity>[],
    };
  }

  Future<void> addTask(
    int projectId,
    String title,
    Status status,
    Priority priority,
  ) async {
    final currentState = state;
    final previousTasks = _extractTasks(currentState);

    emit(
      TaskActionLoading(
        projectId: projectId,
        tasks: previousTasks,
        operation: TaskOperation.create,
      ),
    );

    try {
      final newTask = await addTaskUseCase.call(
        projectId,
        title,
        status,
        priority,
      );

      final updatedTasks = [newTask, ...previousTasks];

      emit(
        TaskActionSuccess(
          projectId: projectId,
          tasks: updatedTasks,
          operation: TaskOperation.create,
        ),
      );

      emit(TaskLoaded(projectId: projectId, tasks: updatedTasks));
    } catch (error) {
      emit(TaskError(message: error.toString()));
      if (previousTasks.isNotEmpty) {
        emit(TaskLoaded(projectId: projectId, tasks: previousTasks));
      }
    }
  }

  Future<void> toggleTask(int taskId, int projectId, Status status) async {
    final currentState = state;
    final previousTasks = _extractTasks(currentState);

    emit(
      TaskActionLoading(
        projectId: projectId,
        tasks: previousTasks,
        operation: TaskOperation.update,
      ),
    );

    try {
      final updatedTask = await toggleTaskUseCase.call(
        taskId,
        projectId,
        status,
      );

      final updatedTasks = previousTasks
          .map((task) => task.id == updatedTask.id ? updatedTask : task)
          .toList();

      emit(
        TaskActionSuccess(
          projectId: projectId,
          tasks: updatedTasks,
          operation: TaskOperation.update,
        ),
      );

      emit(TaskLoaded(projectId: projectId, tasks: updatedTasks));
    } catch (error) {
      emit(TaskError(message: "Failed to update the task"));
      if (previousTasks.isNotEmpty) {
        emit(TaskLoaded(projectId: projectId, tasks: previousTasks));
      }
    }
  }

  Future<void> deleteTask(int taskId, int projectId) async {
    final currentState = state;
    final previousTasks = _extractTasks(currentState);

    emit(
      TaskActionLoading(
        projectId: projectId,
        tasks: previousTasks,
        operation: TaskOperation.delete,
      ),
    );

    try {
      await deleteTaskUseCase.call(taskId: taskId, projectId: projectId);

      final updatedTasks = previousTasks.where((t) => t.id != taskId).toList();

      emit(
        TaskActionSuccess(
          projectId: projectId,
          tasks: updatedTasks,
          operation: TaskOperation.delete,
        ),
      );

      emit(TaskLoaded(projectId: projectId, tasks: updatedTasks));
    } catch (error) {
      emit(TaskError(message: "Failed to delete the task"));
      if (previousTasks.isNotEmpty) {
        emit(TaskLoaded(projectId: projectId, tasks: previousTasks));
      }
    }
  }
}

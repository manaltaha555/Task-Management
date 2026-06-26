import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/constants/app_constants.dart';
import 'package:task_manager/features/tasks/presentation/cubits/task_cubit.dart';
import 'package:task_manager/features/tasks/presentation/cubits/task_state.dart';
import 'package:task_manager/widgets/app_loading_overlay.dart';
import 'package:task_manager/widgets/custom_dialog.dart';
import 'package:task_manager/widgets/custom_snack_bar.dart';

class DeleteTaskDialog extends StatelessWidget {
  const DeleteTaskDialog({
    super.key,
    required this.projectId,
    required this.taskId,
  });

  final int projectId;
  final int taskId;
  static Future<void> show(
    int projectID,
    int taskID,
    TaskCubit taskCubit,
  ) async {
    final context = AppConstants.navigatorKey.currentContext;
    if (context == null) return;
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => BlocProvider.value(
        value: taskCubit,
        child: DeleteTaskDialog(projectId: projectID, taskId: taskID),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskCubit, TaskState>(
      listener: (BuildContext context, state) {
        if (state is TaskActionLoading) {
          AppLoadingOverlay.instance.show();
        }
        if (state is TaskError) {
          AppLoadingOverlay.instance.hide();
          CustomSnackBar.show(state.message);
        }
        if (state is TaskLoaded) {
          AppLoadingOverlay.instance.hide();
          context.pop();
        }
      },
      child: CustomDialog(
        action: "Delete",
        describtion: "Are you sure you want to delete this task?",
        title: "Delete Task",
        onPressed: () {
          context.read<TaskCubit>().deleteTask(taskId, projectId);
        },
      ),
    );
  }
}

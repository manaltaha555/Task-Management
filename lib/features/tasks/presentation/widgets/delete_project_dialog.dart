import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/constants/app_constants.dart';
import 'package:task_manager/features/tasks/presentation/cubits/project_cubit.dart';
import 'package:task_manager/features/tasks/presentation/cubits/project_state.dart';
import 'package:task_manager/widgets/app_loading_overlay.dart';
import 'package:task_manager/widgets/custom_dialog.dart';
import 'package:task_manager/widgets/custom_snack_bar.dart';

class DeleteProjectDialog extends StatelessWidget {
  const DeleteProjectDialog({super.key, required this.projectId});

  final int projectId;
  static Future<void> show(int id, ProjectCubit projectCubit) async {
    final context = AppConstants.navigatorKey.currentContext;
    if (context == null) return;
    await showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => BlocProvider.value(
        value: projectCubit,
        child: DeleteProjectDialog(projectId: id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProjectCubit, ProjectState>(
      listener: (BuildContext context, state) {
        if (state is ProjectActionLoading &&
            state.operation == ProjectOperation.delete) {
          AppLoadingOverlay.instance.show();
        }
        if (state is ProjectError) {
          AppLoadingOverlay.instance.hide();
          CustomSnackBar.show(state.message);
        }
        if (state is ProjectLoaded) {
          AppLoadingOverlay.instance.hide();
          context.pop();
        }
      },
      child: CustomDialog(
        action: "Delete",
        describtion: "Are you sure you want to delete this project?",
        title: "Delete Project",
        onPressed: () {
          context.read<ProjectCubit>().deleteProject(projectId);
        },
      ),
    );
  }
}

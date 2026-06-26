import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/core/utils/logger.dart';
import 'package:task_manager/features/tasks/data/models/status.dart';
import 'package:task_manager/features/tasks/domain/entities/task_entity.dart';
import 'package:task_manager/features/tasks/presentation/cubits/task_cubit.dart';
import 'package:task_manager/features/tasks/presentation/widgets/delete_task_dialog.dart';
import 'package:task_manager/features/tasks/presentation/widgets/priority_badge.dart';
import 'package:task_manager/features/tasks/presentation/widgets/status_bage.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({super.key, required this.task, required this.projectId});

  final TaskEntity task;
  final int projectId;

  @override
  Widget build(BuildContext context) {
    final isDone = task.status == Status.done;
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        context.read<TaskCubit>().toggleTask(task.id!, projectId, task.status);
      },
      onLongPress: () async {
        LoggerService.logInfo("longPress detected");
        final taskCubit = context.read<TaskCubit>();
        DeleteTaskDialog.show(projectId, task.id!, taskCubit);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: scheme.inverseSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDone ? scheme.secondaryContainer : scheme.outline,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? scheme.tertiary : Colors.transparent,
                border: Border.all(
                  color: isDone ? scheme.tertiary : scheme.outline,
                  width: 1.5,
                ),
              ),
              child: isDone
                  ? const Icon(Icons.check, size: 13, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: isDone
                          ? scheme.onSurfaceVariant
                          : scheme.onSurface,
                      decoration: isDone ? TextDecoration.lineThrough : null,
                      decorationColor: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      StatusBadge(status: task.status),
                      const SizedBox(width: 10),
                      PriorityBadge(priority: task.priority),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:task_manager/features/tasks/domain/entities/task_entity.dart';

class TaskCountRow extends StatelessWidget {
  const TaskCountRow({super.key, required this.tasks});
  final List<TaskEntity> tasks;

  @override
  Widget build(BuildContext context) {
    final done = tasks.where((t) => t.status.name == 'done').length;
    final total = tasks.length;
    final progress = total == 0 ? 0.0 : done / total;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$done / $total tasks done',
              style: textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            Text(
              '${(progress * 100).round()}%',
              style: textTheme.labelMedium?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 5,
            backgroundColor: scheme.inverseSurface,
            valueColor: AlwaysStoppedAnimation(scheme.primary),
          ),
        ),
      ],
    );
  }
}

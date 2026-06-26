import 'package:flutter/material.dart';
import 'package:task_manager/core/core.dart';
import 'package:task_manager/features/tasks/data/models/priority.dart';

class PriorityBadge extends StatelessWidget {
  const PriorityBadge({super.key, required this.priority});

  final Priority priority;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (priority) {
      Priority.low => ('Low', AppColors.low),
      Priority.medium => ('Medium', AppColors.medium),
      Priority.high => ('High', AppColors.high),
    };
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(label, style: textTheme.labelMedium!.copyWith(color: color)),
      ],
    );
  }
}

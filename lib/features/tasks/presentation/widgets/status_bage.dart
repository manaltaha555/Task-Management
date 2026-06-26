import 'package:flutter/material.dart';
import 'package:task_manager/core/theme/app_colors.dart';
import 'package:task_manager/features/tasks/data/models/status.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final Status status;

  @override
  Widget build(BuildContext context) {
    final (label, bg, fg) = switch (status) {
      Status.pending => ('Pending', AppColors.pendingBg, AppColors.pendingFg),
      Status.inProgress => (
        'In Progress',
        AppColors.inProgressBg,
        AppColors.inProgressFg,
      ),
      Status.done => ('Done', AppColors.doneBg, AppColors.doneFg),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelSmall!.copyWith(color: fg, letterSpacing: 0.2),
      ),
    );
  }
}

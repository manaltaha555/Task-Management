import 'package:flutter/material.dart';
import 'package:task_manager/core/core.dart';
import 'package:task_manager/features/tasks/data/models/priority.dart';

class PriorityPicker extends StatelessWidget {
  const PriorityPicker({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final Priority selected;
  final ValueChanged<Priority> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final options = [
      (
        Priority.low,
        'Low',
        scheme.onSurfaceVariant,
        scheme.surfaceContainerHighest,
      ),
      (Priority.medium, 'Medium', AppColors.pendingFg, AppColors.pendingBg),
      (Priority.high, 'High', scheme.error, AppColors.errorfg),
    ];

    return Row(
      children: options.map((opt) {
        final (priority, label, fg, bg) = opt;
        final isSelected = priority == selected;

        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(priority),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: EdgeInsets.only(
                right: priority != Priority.high ? 10 : 0,
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? bg : scheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? fg : scheme.outline,
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: fg,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    style: textTheme.labelSmall?.copyWith(
                      color: isSelected ? fg : scheme.onSurfaceVariant,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

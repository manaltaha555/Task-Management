import 'package:flutter/material.dart';
import 'package:task_manager/widgets/shimmer_box.dart';

class TaskCardSkeleton extends StatelessWidget {
  const TaskCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          ShimmerBox(width: 22, height: 22, borderRadius: 99),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ShimmerBox(
                  width: double.infinity,
                  height: 13,
                  borderRadius: 5,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const ShimmerBox(width: 64, height: 20, borderRadius: 99),
                    const SizedBox(width: 8),
                    ShimmerBox(width: 48, height: 10, borderRadius: 4),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
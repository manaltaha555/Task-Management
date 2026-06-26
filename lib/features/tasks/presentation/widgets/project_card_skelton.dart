import 'package:flutter/material.dart';
import 'package:task_manager/widgets/shimmer_box.dart';

class ProjectCardSkeleton extends StatelessWidget {
  const ProjectCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const ShimmerBox(width: 140, height: 15, borderRadius: 6),
              ShimmerBox(width: 72, height: 24, borderRadius: 99),
            ],
          ),
          const SizedBox(height: 12),
          const ShimmerBox(width: double.infinity, height: 12, borderRadius: 6),
          const SizedBox(height: 6),
          const ShimmerBox(width: 200, height: 12, borderRadius: 6),
          const SizedBox(height: 16),
          Row(
            children: [
              const ShimmerBox(width: 60, height: 10, borderRadius: 4),
              const SizedBox(width: 12),
              const ShimmerBox(width: 40, height: 10, borderRadius: 4),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:task_manager/core/core.dart';
import 'package:task_manager/features/profile/presentation/cubit/theme_cubit.dart';

class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
  });

  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = context.read<ThemeCubit>().state.isDark;
    return Shimmer.fromColors(
      baseColor: isDark ? AppColors.darkBaseColor : AppColors.lightBaseColor,
      highlightColor: isDark
          ? AppColors.darkHighlightColor
          : AppColors.lightHighlightColor,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: scheme.outline,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

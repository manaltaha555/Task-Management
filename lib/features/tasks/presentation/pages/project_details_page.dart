import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/routes/app_routes.dart';
import 'package:task_manager/features/tasks/domain/entities/project_entity.dart';
import 'package:task_manager/features/tasks/domain/entities/task_entity.dart';
import 'package:task_manager/features/tasks/presentation/cubits/task_cubit.dart';
import 'package:task_manager/features/tasks/presentation/cubits/task_state.dart';
import 'package:task_manager/features/tasks/presentation/widgets/status_bage.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_card.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_card_skelton.dart';
import 'package:task_manager/features/tasks/presentation/widgets/task_count_row.dart';
import 'package:task_manager/widgets/app_loading_overlay.dart';
import 'package:task_manager/widgets/custom_floating_action_button.dart';
import 'package:task_manager/widgets/custom_snack_bar.dart';
import 'package:task_manager/widgets/empty_state.dart';

class ProjectDetailScreen extends StatefulWidget {
  const ProjectDetailScreen({super.key, required this.project});

  final ProjectEntity project;

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TaskCubit>().getTasks(widget.project.id!);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: BlocConsumer<TaskCubit, TaskState>(
        listener: (context, state) {
          if (state is TaskActionLoading &&
              state.operation == TaskOperation.update) {
            AppLoadingOverlay.instance.show();
          }
          if (state is TaskActionSuccess &&
              state.operation == TaskOperation.update) {
            AppLoadingOverlay.instance.hide();
          }
          if (state is TaskError) {
            CustomSnackBar.show(state.message);
          }
        },
        builder: (context, state) {
          final tasks = switch (state) {
            TaskLoaded(:final tasks) => tasks,
            TaskActionLoading(:final tasks) => tasks,
            TaskActionSuccess(:final tasks) => tasks,
            _ => <TaskEntity>[],
          };

          return RefreshIndicator(
            onRefresh: () async =>
                await context.read<TaskCubit>().getTasks(widget.project.id!),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () => context.pop(),
                                icon: const Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  size: 18,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                widget.project.title,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium!
                                    .copyWith(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        StatusBadge(status: widget.project.status),
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.project.description.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            widget.project.description,
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w400,
                                  height: 1.5,
                                ),
                          ),
                        ],
                        const SizedBox(height: 16),
                        TaskCountRow(tasks: tasks),
                      ],
                    ),
                  ),
                ),

                // ── Tasks section label ──────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: Text(
                      'TASKS',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                if (state is TaskLoading)
                  SliverList.builder(
                    itemCount: 7,
                    itemBuilder: (context, index) => const TaskCardSkeleton(),
                  ),

                if (state is TaskError)
                  SliverFillRemaining(
                    child: Center(
                      child: Text(
                        state.message,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ),
                  ),

                if (state is! TaskLoading &&
                    state is! TaskError &&
                    tasks.isEmpty)
                  SliverFillRemaining(
                    child: EmptyState(
                      icon: Icons.task_alt_rounded,
                      title: 'No tasks yet',
                      subtitle:
                          'Add your first task to start tracking progress.',
                    ),
                  ),

                if (tasks.isNotEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
                    sliver: SliverList.separated(
                      itemCount: tasks.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (_, i) => TaskCard(
                        task: tasks[i],
                        projectId: widget.project.id!,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: CustomFloatingActionButton(
        onPressed: () =>
            context.push(AppRoutes.addTaskFullPath, extra: widget.project.id!),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/features/tasks/domain/entities/project_entity.dart';
import 'package:task_manager/features/tasks/presentation/cubits/project_cubit.dart';
import 'package:task_manager/features/tasks/presentation/cubits/project_state.dart';
import 'package:task_manager/features/tasks/presentation/widgets/custom_serach_bar.dart';
import 'package:task_manager/features/tasks/presentation/widgets/project_card.dart';
import 'package:task_manager/features/tasks/presentation/widgets/project_card_skelton.dart';
import 'package:task_manager/widgets/empty_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProjectCubit>().getProjects();
  }

  Future<void> _onRefresh() async {
    await context.read<ProjectCubit>().getProjects();
  }


  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return BlocBuilder<ProjectCubit, ProjectState>(
      builder: (context, state) {
        final projects = switch (state) {
          ProjectLoaded(:final projects) => projects,
          ProjectActionLoading(:final projects) => projects,
          ProjectActionSuccess(:final projects) => projects,
          _ => <ProjectEntity>[],
        };

        return RefreshIndicator(
          onRefresh: _onRefresh,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              if (state is ProjectLoading)
                SliverPadding(
                  padding: const EdgeInsets.only(top: 32),
                  sliver: SliverList.builder(
                    itemCount: 5,
                    itemBuilder: (context, index) =>
                        const ProjectCardSkeleton(),
                  ),
                ),

              if (state is ProjectError)
                SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.wifi_off_rounded,
                          size: 36,
                          color: scheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Something went wrong',
                          style: textTheme.labelLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          state.message,
                          style: textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: _onRefresh,
                          child: Text(
                            'Try again',
                            style: textTheme.labelMedium!.copyWith(
                              color: scheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              if (state is! ProjectLoading &&
                  state is! ProjectError &&
                  projects.isEmpty)
                SliverFillRemaining(
                  child: EmptyState(
                    icon: Icons.folder_open_rounded,
                    title: 'No projects yet',
                    subtitle:
                        'Create your first project to start organising tasks.',
                  ),
                ),

              if (projects.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: 20,
                      left: 20,
                      bottom: 24,
                      top: 64,
                    ),
                    child: CustomSearchBar(),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.only(right: 20, left: 20),
                  sliver: SliverList.separated(
                    itemCount: projects.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => ProjectCard(
                      project: projects[i],
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 50)),
              ],
            ],
          ),
        );
      },
    );
  }
}

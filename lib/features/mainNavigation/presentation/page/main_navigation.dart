import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/core.dart';
import 'package:task_manager/features/mainNavigation/presentation/cubit/bottom_nav_bar_cubit.dart';
import 'package:task_manager/features/mainNavigation/presentation/widgets/snake_nav_bar.dart';
import 'package:task_manager/widgets/custom_floating_action_button.dart';
import 'package:task_manager/features/profile/presentation/page/profile_page.dart';
import 'package:task_manager/features/tasks/presentation/pages/home_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    final initialIndex = context.read<BottomNavBarCubit>().state;
    _controller = PageController(initialPage: initialIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap(int index) {
    context.read<BottomNavBarCubit>().updateIndex(index);
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return BlocBuilder<BottomNavBarCubit, int>(
      builder: (context, selectedIndex) {
        return Scaffold(
          backgroundColor: scheme.surface,
          extendBody: true,
          floatingActionButton: selectedIndex == 0
              ? CustomFloatingActionButton(
                  onPressed: () =>
                      context.push(AppRoutes.createProjectFullPath),
                )
              : null,
          body: PageView(
            controller: _controller,
            onPageChanged: (index) {
              context.read<BottomNavBarCubit>().updateIndex(index);
            },
            children: const [HomePage(), ProfilePage()],
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(bottom: 20, left: 120, right: 120),
            child: SnakeNavBar(
              selectedIndex: selectedIndex,
              onTap: _onTap,
              items: const [Icons.home_rounded, Icons.person_rounded],
            ),
          ),
        );
      },
    );
  }
}


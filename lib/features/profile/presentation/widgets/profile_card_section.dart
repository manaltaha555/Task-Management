import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_state.dart';
import 'package:task_manager/features/profile/presentation/cubit/theme_cubit.dart';
import 'package:task_manager/features/profile/presentation/widgets/profile_item.dart';
import 'package:task_manager/widgets/gradient_switch.dart';

class ProfileCardSection extends StatelessWidget {
  const ProfileCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final state = context.read<AuthCubit>().state as AuthSuccess;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        children: [
          ProfileItem(
            icon: Icons.person_outline,
            title: "Username",
            value: state.user.username,
          ),

          const SizedBox(height: 10),

          ProfileItem(
            icon: Icons.email_outlined,
            title: "Email",
            value: state.user.email,
          ),

          const SizedBox(height: 10),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.dark_mode_outlined,
                size: 18,
                color: scheme.primary,
              ),
            ),
            title: Text(
              "Theme",
              style: TextStyle(
                color: scheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
            trailing: GradientSwitch(
              value: context.read<ThemeCubit>().state.isDark,
              onChanged: (value) => context.read<ThemeCubit>().toggleTheme(),
            ),
          ),
        ],
      ),
    );
  }
}

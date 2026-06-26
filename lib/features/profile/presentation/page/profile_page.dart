import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_state.dart';
import 'package:task_manager/features/profile/presentation/widgets/logout_confirm_dialog.dart';
import 'package:task_manager/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:task_manager/features/profile/presentation/widgets/profile_card_section.dart';
import 'package:task_manager/widgets/custom_elevated_button.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.read<AuthCubit>().state as AuthSuccess;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 100),
          ProfileAvatar(user: state.user),
          const SizedBox(height: 32),
          ProfileCardSection(),
          const SizedBox(height: 50),
          CustomElevatedButton(
            text: 'Log out',
            width: MediaQuery.of(context).size.width * 0.85,
            onPressed: () async {
              await LogoutConfirmDialog.show();
            },
          ),
        ],
      ),
    );
  }
}

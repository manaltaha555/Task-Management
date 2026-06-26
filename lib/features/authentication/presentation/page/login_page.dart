import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/core.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_state.dart';
import 'package:task_manager/widgets/custom_elevated_button.dart';
import 'package:task_manager/widgets/custom_snack_bar.dart';
import 'package:task_manager/widgets/custom_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthError) {
              CustomSnackBar.show(state.message);
            }
          },
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 64),
                Center(
                  child: Container(
                    width: 75,
                    height: 75,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [scheme.primary, scheme.secondary],
                      ),
                    ),
                    child: Icon(Icons.check, color: Colors.white, size: 50),
                  ),
                ),
                const SizedBox(height: 20),
                Text('Welcome Back', style: textTheme.headlineLarge),
                const SizedBox(height: 8),
                Text(
                  'Manage your tasks smoothly',
                  textAlign: TextAlign.center,
                  style: textTheme.headlineMedium!.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 40),
                CustomTextField(
                  keyboardType: TextInputType.emailAddress,
                  controller: _emailController,
                  hint: "Email",
                  icon: Icons.email_outlined,
                  validator: (value) => Validators.email(value),
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  controller: _passwordController,
                  obscure: _obscurePassword,
                  hint: "Password",
                  validator: (value) => Validators.password(value),
                  icon: Icons.lock_outline,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: scheme.onSurfaceVariant,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                // Forgot Password Text
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot Password?',
                      style: textTheme.labelMedium!.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                CustomElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<AuthCubit>().login(
                        email: _emailController.text.trim(),
                        password: _passwordController.text.trim(),
                      );
                    }
                  },
                  text: "Login",
                ),
                const SizedBox(height: 24),
                Align(
                  alignment: AlignmentDirectional.center,
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Don't have an account? ",
                          style: textTheme.labelMedium!.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        TextSpan(
                          text: 'Sign Up',
                          style: textTheme.labelMedium!.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.push(AppRoutes.signup);
                            },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                BlocSelector<AuthCubit, AuthState, bool>(
                  selector: (state) => state is AuthLoading,
                  builder: (context, isLoading) {
                    if (isLoading) {
                      return Center(child: const CircularProgressIndicator());
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

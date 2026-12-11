import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/auth_colors.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../ui/widgets/custom_elevated_button.dart';
import '../cubit/login/login_cubit.dart';
import '../cubit/login/login_states.dart';
import 'auth_field.dart';
import 'auth_message_banner.dart';
import 'google_button.dart';
import 'or_divider.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() => _errorMessage = null);

    context.read<LoginCubit>().login(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          showAppSnackBar(context, 'Signed in successfully');
          Navigator.pushReplacementNamed(context, AppRoutes.homeRoute);
        } else if (state is LoginError) {
          setState(() => _errorMessage = state.message);
          showAppSnackBar(context, state.message, isError: true);
        }
      },
      builder: (context, state) {
        final isLoading = state is LoginLoading;

        return Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              AuthField(
                label: 'Email address',
                hint: 'you@example.com',
                controller: _emailController,
                validator: AppValidators.validateEmail,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                prefixIcon: AuthField.icon(Icons.mail_outline_rounded),
              ),
              const SizedBox(height: 16),
              AuthField(
                label: 'Password',
                hint: 'Enter your password',
                controller: _passwordController,
                validator: AppValidators.validateRequired,
                isPassword: true,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                prefixIcon: AuthField.icon(Icons.lock_outline_rounded),
                trailingLabel: GestureDetector(
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.forgotPasswordRoute,
                  ),
                  child: Text(
                    'Forgot password?',
                    style: context.auth.linkStyle,
                  ),
                ),
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 16),
                AuthMessageBanner(message: _errorMessage!),
              ],
              const SizedBox(height: 20),
              CustomElevatedButton(
                text: 'Sign In',
                onPressed: _submit,
                isLoading: isLoading,
                backgroundColor: AppColors.brandBlue,
                textStyle: AppStyles.authButton,
                width: double.infinity,
                height: 52,
                borderRadius: 14,
                trailing: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: AppColors.whiteColor,
                ),
              ),
              const SizedBox(height: 20),
              const OrDivider(),
              const SizedBox(height: 20),
              GoogleButton(
                onPressed: () => showAppSnackBar(
                  context,
                  'Google sign-in is not available yet.',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../ui/widgets/custom_elevated_button.dart';
import '../cubit/forgot_password/forgot_password_cubit.dart';
import '../cubit/forgot_password/forgot_password_states.dart';
import '../widgets/auth_field.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/password_strength_bar.dart';

/// Final step: choose the new password (PUT auth/resetPassword).
/// Receives the e-mail as route argument.
class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final email = args is String ? args : '';

    return BlocProvider<ForgotPasswordCubit>(
      create: (_) => getIt<ForgotPasswordCubit>(),
      child: _ResetPasswordView(email: email),
    );
  }
}

class _ResetPasswordView extends StatefulWidget {
  const _ResetPasswordView({required this.email});

  final String email;

  @override
  State<_ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<_ResetPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<ForgotPasswordCubit>().resetPassword(
          email: widget.email,
          newPassword: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordResetSuccess) {
          showAppSnackBar(context, 'Password updated. Please sign in.');
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.loginRoute,
            (route) => false,
          );
        } else if (state is ForgotPasswordError) {
          showAppSnackBar(context, state.message, isError: true);
        }
      },
      builder: (context, state) {
        return AuthScaffold(
          title: 'Create new password',
          subtitle: 'Choose a strong password you have not used before.',
          onBack: () => Navigator.pop(context),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                AuthField(
                  label: 'New password',
                  hint: 'Minimum 8 characters',
                  controller: _passwordController,
                  validator: AppValidators.validatePassword,
                  isPassword: true,
                  textInputAction: TextInputAction.next,
                  onChanged: (_) => setState(() {}),
                  prefixIcon: AuthField.icon(Icons.lock_outline_rounded),
                ),
                const SizedBox(height: 10),
                PasswordStrengthBar(password: _passwordController.text),
                const SizedBox(height: 16),
                AuthField(
                  label: 'Confirm password',
                  hint: 'Re-enter your password',
                  controller: _confirmController,
                  validator: (v) => AppValidators.validateConfirmPassword(
                    v,
                    _passwordController.text,
                  ),
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  prefixIcon: AuthField.icon(Icons.lock_outline_rounded),
                ),
                const SizedBox(height: 20),
                CustomElevatedButton(
                  text: 'Reset Password',
                  onPressed: _submit,
                  isLoading: state is ForgotPasswordLoading,
                  backgroundColor: AppColors.brandBlue,
                  textStyle: AppStyles.authButton,
                  width: double.infinity,
                  height: 52,
                  borderRadius: 14,
                  trailing: const Icon(
                    Icons.check_rounded,
                    size: 18,
                    color: AppColors.whiteColor,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
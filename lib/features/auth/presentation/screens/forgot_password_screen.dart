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
import '../widgets/step_indicator.dart';

/// Step 1 of 2: ask for the e-mail and send the 6-digit code.
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ForgotPasswordCubit>(
      create: (_) => getIt<ForgotPasswordCubit>(),
      child: const _ForgotPasswordView(),
    );
  }
}

class _ForgotPasswordView extends StatefulWidget {
  const _ForgotPasswordView();

  @override
  State<_ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<_ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendCode() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<ForgotPasswordCubit>().sendCode(_emailController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordCodeSent) {
          showAppSnackBar(context, state.message);
          Navigator.pushNamed(
            context,
            AppRoutes.verifyCodeRoute,
            arguments: _emailController.text.trim(),
          );
        } else if (state is ForgotPasswordError) {
          showAppSnackBar(context, state.message, isError: true);
        }
      },
      builder: (context, state) {
        return AuthScaffold(
          title: 'Reset your password',
          subtitle: "We'll send a 6-digit verification code to your email.",
          onBack: () => Navigator.pop(context),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const StepIndicator(currentStep: 0),
                const SizedBox(height: 20),
                AuthField(
                  label: 'Email address',
                  hint: 'you@example.com',
                  controller: _emailController,
                  validator: AppValidators.validateEmail,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _sendCode(),
                  prefixIcon: AuthField.icon(Icons.mail_outline_rounded),
                ),
                const SizedBox(height: 16),
                CustomElevatedButton(
                  text: 'Send Verification Code',
                  onPressed: _sendCode,
                  isLoading: state is ForgotPasswordLoading,
                  backgroundColor: AppColors.brandBlue,
                  textStyle: AppStyles.authButton,
                  width: double.infinity,
                  height: 52,
                  borderRadius: 14,
                  trailing: const Icon(
                    Icons.send_outlined,
                    size: 16,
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
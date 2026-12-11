import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/auth_colors.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../ui/widgets/custom_elevated_button.dart';
import '../cubit/register/register_cubit.dart';
import '../cubit/register/register_states.dart';
import 'auth_field.dart';
import 'auth_message_banner.dart';
import 'google_button.dart';
import 'or_divider.dart';
import 'password_strength_bar.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  String? _errorMessage;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() => _errorMessage = null);

    // Route's API wants one `name` and an Egyptian number like 01001234567.
    final name =
        '${_firstNameController.text.trim()} ${_lastNameController.text.trim()}'
            .trim();
    final phone =
        '0${AppValidators.normalizeEgyptMobile(_phoneController.text)}';

    context.read<RegisterCubit>().register(
          name: name,
          email: _emailController.text.trim(),
          password: _passwordController.text,
          rePassword: _confirmController.text,
          phone: phone,
        );
  }

  Future<void> _showSuccessDialog(String name) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: context.auth.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          icon: const Icon(
            Icons.check_circle_rounded,
            color: AppColors.greenColor,
            size: 48,
          ),
          title: Text(
            'Account created',
            textAlign: TextAlign.center,
            style: context.auth.titleStyle.copyWith(fontSize: 20),
          ),
          content: Text(
            name.isEmpty
                ? 'Welcome to PRIME! Your account is ready.'
                : 'Welcome to PRIME, $name! Your account is ready.',
            textAlign: TextAlign.center,
            style: context.auth.subtitleStyle,
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text('Continue', style: context.auth.linkStyle),
            ),
          ],
        );
      },
    );

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.homeRoute);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          _showSuccessDialog(state.user.name);
        } else if (state is RegisterError) {
          setState(() => _errorMessage = state.message);
          showAppSnackBar(context, state.message, isError: true);
        }
      },
      builder: (context, state) {
        final isLoading = state is RegisterLoading;

        return Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: AuthField(
                      label: 'First name',
                      hint: 'Karim',
                      controller: _firstNameController,
                      validator: AppValidators.validateFullName,
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AuthField(
                      label: 'Last name',
                      hint: 'Mansour',
                      controller: _lastNameController,
                      validator: AppValidators.validateFullName,
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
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
                label: 'Mobile number',
                hint: '100 234 5678',
                controller: _phoneController,
                validator: AppValidators.validateEgyptMobile,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 8),
                  child: Center(
                    widthFactor: 1,
                    child: Text(
                      '+20',
                      style: context.auth.labelStyle.copyWith(
                        fontSize: 13,
                        letterSpacing: 0,
                        color: context.auth.textDark,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              AuthField(
                label: 'Password',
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
              if (_errorMessage != null) ...[
                const SizedBox(height: 16),
                AuthMessageBanner(message: _errorMessage!),
              ],
              const SizedBox(height: 20),
              CustomElevatedButton(
                text: 'Create Account',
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
                  'Google sign-up is not available yet.',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
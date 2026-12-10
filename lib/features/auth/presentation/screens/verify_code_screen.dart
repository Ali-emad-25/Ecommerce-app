import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_routes.dart';
import '../../../../core/utils/app_snackbar.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../ui/widgets/custom_elevated_button.dart';
import '../cubit/forgot_password/forgot_password_cubit.dart';
import '../cubit/forgot_password/forgot_password_states.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/otp_input.dart';
import '../widgets/step_indicator.dart';

/// Step 2 of 2: enter the 6-digit code. Receives the e-mail as route argument.
class VerifyCodeScreen extends StatelessWidget {
  const VerifyCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    final email = args is String ? args : '';

    return BlocProvider<ForgotPasswordCubit>(
      create: (_) => getIt<ForgotPasswordCubit>(),
      child: _VerifyCodeView(email: email),
    );
  }
}

class _VerifyCodeView extends StatefulWidget {
  const _VerifyCodeView({required this.email});

  final String email;

  @override
  State<_VerifyCodeView> createState() => _VerifyCodeViewState();
}

class _VerifyCodeViewState extends State<_VerifyCodeView> {
  static const _resendSeconds = 30;

  String _code = '';
  int _secondsLeft = _resendSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsLeft = _resendSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() => _secondsLeft--);
      if (_secondsLeft <= 0) timer.cancel();
    });
  }

  void _verify() {
    FocusScope.of(context).unfocus();
    if (_code.length != 6) return;
    context.read<ForgotPasswordCubit>().verifyCode(_code);
  }

  void _resend() {
    context.read<ForgotPasswordCubit>().sendCode(widget.email);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordCodeVerified) {
          Navigator.pushNamed(
            context,
            AppRoutes.resetPasswordRoute,
            arguments: widget.email,
          );
        } else if (state is ForgotPasswordCodeSent) {
          showAppSnackBar(context, state.message);
          setState(_startTimer);
        } else if (state is ForgotPasswordError) {
          showAppSnackBar(context, state.message, isError: true);
        }
      },
      builder: (context, state) {
        final isLoading = state is ForgotPasswordLoading;
        final canResend = _secondsLeft <= 0 && !isLoading;

        return AuthScaffold(
          title: 'Verify your email',
          subtitle: widget.email.isEmpty
              ? 'Enter the 6-digit code we sent to your email.'
              : 'Enter the 6-digit code we sent to ${widget.email}.',
          onBack: () => Navigator.pop(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StepIndicator(currentStep: 1),
              const SizedBox(height: 20),
              Text('VERIFICATION CODE', style: AppStyles.fieldLabel),
              const SizedBox(height: 10),
              OtpInput(onChanged: (v) => setState(() => _code = v)),
              const SizedBox(height: 20),
              CustomElevatedButton(
                text: 'Verify Code',
                onPressed: _code.length == 6 ? _verify : null,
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
              const SizedBox(height: 16),
              Center(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text("Didn't get the code? ", style: AppStyles.authSubtitle),
                    GestureDetector(
                      onTap: canResend ? _resend : null,
                      child: Text(
                        _secondsLeft > 0 ? 'Resend in ${_secondsLeft}s' : 'Resend',
                        style: AppStyles.authLink.copyWith(
                          color: canResend
                              ? AppColors.brandBlue
                              : AppColors.authHint,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
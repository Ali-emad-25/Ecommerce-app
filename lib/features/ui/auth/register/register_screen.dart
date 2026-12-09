import 'package:ecommerce_app/core/di/auth_locator.dart';
import 'package:ecommerce_app/core/utils/app_colors.dart';
import 'package:ecommerce_app/core/utils/app_routes.dart';
import 'package:ecommerce_app/core/utils/app_styles.dart';
import 'package:ecommerce_app/core/utils/validators.dart';
import 'package:ecommerce_app/features/ui/auth/widgets/auth_widgets.dart';
import 'package:ecommerce_app/features/ui/widgets/custom_elevated_button.dart';
import 'package:ecommerce_app/features/ui/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'feature/cubit/register_cubit.dart';
import 'feature/cubit/register_states.dart';

/// The signup screen from the design: same navy background and blue card as
/// signin, with the filled bag icon and four fields.
///
/// It owns its [RegisterCubit], so it can be mounted straight from the routes
/// table without a provider above it.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  late final RegisterCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = AuthLocator.createRegisterCubit();
  }

  @override
  void dispose() {
    _cubit.close();
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    _cubit.register(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
    );
  }

  /// Signup signs the user in, so it lands on home and drops the auth screens
  /// from the stack.
  void _goHome() {
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.homeRoute,
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RegisterCubit>.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: AppColors.primaryDark,
        body: SafeArea(
          child: BlocListener<RegisterCubit, RegisterState>(
            listenWhen: (RegisterState previous, RegisterState current) =>
                previous.status != current.status ||
                previous.errorMessage != current.errorMessage,
            listener: (BuildContext context, RegisterState state) {
              if (state.status == RegisterStatus.failure &&
                  state.errorMessage != null &&
                  state.errorField == null) {
                // Field errors are shown under their field instead.
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(state.errorMessage!),
                      backgroundColor: AppColors.redColor,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
              }

              if (state.status == RegisterStatus.success &&
                  state.session != null) {
                _goHome();
              }
            },
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const AuthTopLabel('sign up'),
                  Expanded(child: _buildCard()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(AuthLayout.cardRadius),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.blackColor.withValues(alpha: 0.2),
            blurRadius: 18.r,
            offset: Offset(0, 8.h),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double minContentHeight =
              constraints.maxHeight > (AuthLayout.cardPaddingVertical * 2)
                  ? constraints.maxHeight -
                      (AuthLayout.cardPaddingVertical * 2)
                  : 0;

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: AuthLayout.cardPaddingHorizontal,
              vertical: AuthLayout.cardPaddingVertical,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: minContentHeight),
              child: Form(
                key: _formKey,
                child: BlocBuilder<RegisterCubit, RegisterState>(
                  builder: (BuildContext context, RegisterState state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        const Center(child: AuthFilledStoreBagIcon()),
                        SizedBox(height: 28.h),
                        _buildField(
                          state: state,
                          fieldKey: 'name',
                          label: 'Full Name',
                          hint: 'enter your full name',
                          controller: _nameController,
                          validator: AppValidators.validateFullName,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(height: 20.h),
                        _buildField(
                          state: state,
                          fieldKey: 'phone',
                          label: 'Mobile Number',
                          hint: 'enter your mobile no.',
                          controller: _phoneController,
                          validator: AppValidators.validatePhoneNumber,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(height: 20.h),
                        _buildField(
                          state: state,
                          fieldKey: 'email',
                          label: 'E-mail address',
                          hint: 'enter your email address',
                          controller: _emailController,
                          validator: AppValidators.validateEmail,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                        ),
                        SizedBox(height: 20.h),
                        _buildField(
                          state: state,
                          fieldKey: 'password',
                          label: 'Password',
                          hint: 'enter your password',
                          controller: _passwordController,
                          validator: AppValidators.validatePassword,
                          textInputAction: TextInputAction.done,
                          obscure: true,
                          onSubmitted: (_) => _submit(),
                        ),
                        SizedBox(height: 26.h),
                        CustomElevatedButton(
                          text: 'Sign up',
                          onPressed: _submit,
                          backgroundColor: AppColors.whiteColor,
                          textStyle: AppStyles.semi20Primary.copyWith(
                            fontSize: 16.sp,
                          ),
                          height: 50.h,
                          borderRadius: 12.r,
                          isLoading: state.isLoading,
                        ),
                        if (state.hasError && state.errorField == null)
                          Padding(
                            padding: EdgeInsets.only(top: 12.h),
                            child: Text(
                              state.errorMessage!,
                              textAlign: TextAlign.center,
                              style: AppStyles.regular12Text.copyWith(
                                color: AppColors.whiteColor,
                                fontSize: 12.5.sp,
                                height: 1.3,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Label + white field, plus the server's message under the field when the
  /// API blamed this one.
  Widget _buildField({
    required RegisterState state,
    required String fieldKey,
    required String label,
    required String hint,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction? textInputAction,
    bool obscure = false,
    ValueChanged<String>? onSubmitted,
  }) {
    final bool showServerError =
        state.errorField == fieldKey && state.errorMessage != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AuthFieldLabel(label),
        SizedBox(height: 8.h),
        CustomTextFormField(
          controller: controller,
          hintText: hint,
          hintStyle: AppStyles.light14SearchHint,
          textStyle: AppStyles.regular14Text,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          isPassword: obscure,
          validator: validator,
          onFieldSubmitted: onSubmitted,
          onChanged: (_) => context.read<RegisterCubit>().clearErrors(),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14.w,
            vertical: 15.h,
          ),
        ),
        if (showServerError)
          Padding(
            padding: EdgeInsets.only(top: 6.h),
            child: Text(
              state.errorMessage!,
              style: AppStyles.regular12Text.copyWith(
                color: AppColors.whiteColor,
                fontSize: 11.5.sp,
                height: 1.3,
              ),
            ),
          ),
      ],
    );
  }
}

import 'package:ecommerce_app/core/di/auth_locator.dart';
import 'package:ecommerce_app/core/utils/app_colors.dart';
import 'package:ecommerce_app/core/utils/app_routes.dart';
import 'package:ecommerce_app/core/utils/app_styles.dart';
import 'package:ecommerce_app/core/utils/validators.dart';
import 'package:ecommerce_app/domain/auth/entities/auth_session.dart';
import 'package:ecommerce_app/features/ui/auth/widgets/auth_widgets.dart';
import 'package:ecommerce_app/features/ui/widgets/custom_elevated_button.dart';
import 'package:ecommerce_app/features/ui/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'cubit/login_cubit.dart';
import 'cubit/login_states.dart';

/// The signin screen from the design: navy background, blue card, white fields.
///
/// It owns its [LoginCubit], so it can be mounted straight from the routes
/// table without a provider above it.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  late final LoginCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = AuthLocator.createLoginCubit();
  }

  @override
  void dispose() {
    _cubit.close();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    _cubit.login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  /// Signin is the entry point, so the home screen replaces it: there is
  /// nothing to go back to.
  void _goHome() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.homeRoute);
  }

  void _showInfo(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  void _onForgotPassword() {
    // TODO(app): route to the forgot-password flow.
    _showInfo('Forgot password is not wired yet.');
  }

  void _onCreateAccount() {
    Navigator.of(context).pushNamed(AppRoutes.registerRoute);
  }

  /// The API rejects anything shorter, so the field only checks that something
  /// was typed: a stricter rule here would lock out existing accounts.
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'this field is required';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginCubit>.value(
      value: _cubit,
      child: Scaffold(
        backgroundColor: AppColors.primaryDark,
        body: SafeArea(
          child: BlocListener<LoginCubit, LoginState>(
            listenWhen: (LoginState previous, LoginState current) =>
                previous.status != current.status ||
                previous.errorMessage != current.errorMessage,
            listener: (BuildContext context, LoginState state) {
              if (state.status == LoginStatus.failure &&
                  state.errorMessage != null) {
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

              if (state.status == LoginStatus.success) {
                final AuthSession? session = state.session;
                if (session != null) _goHome();
              }
            },
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const AuthTopLabel('sign in'),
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
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        const Center(child: AuthStoreBagIcon()),
                        SizedBox(height: 32.h),
                        Text(
                          'Welcome Back To The Store',
                          textAlign: TextAlign.center,
                          style: AppStyles.semi24White.copyWith(
                            fontSize: 23.sp,
                            fontWeight: FontWeight.w700,
                            height: 1.25,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'Please sign in with your mail',
                          textAlign: TextAlign.center,
                          style: AppStyles.regular14Text.copyWith(
                            color: AppColors.whiteColor.withValues(alpha: 0.75),
                            fontSize: 13.sp,
                          ),
                        ),
                        SizedBox(height: 30.h),
                        // The design says "User Name", but this API signs in
                        // with an email, so the field asks for one.
                        const AuthFieldLabel('Email'),
                        SizedBox(height: 8.h),
                        CustomTextFormField(
                          controller: _emailController,
                          hintText: 'enter your email',
                          hintStyle: AppStyles.light14SearchHint,
                          textStyle: AppStyles.regular14Text,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          validator: AppValidators.validateEmail,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 15.h,
                          ),
                        ),
                        SizedBox(height: 18.h),
                        const AuthFieldLabel('Password'),
                        SizedBox(height: 8.h),
                        CustomTextFormField(
                          controller: _passwordController,
                          hintText: 'enter your password',
                          hintStyle: AppStyles.light14SearchHint,
                          textStyle: AppStyles.regular14Text,
                          isPassword: true,
                          textInputAction: TextInputAction.done,
                          validator: _validatePassword,
                          onFieldSubmitted: (_) => _submit(),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 15.h,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: _onForgotPassword,
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                horizontal: 4.w,
                                vertical: 6.h,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'Forgot password',
                              style: AppStyles.regular12Text.copyWith(
                                color: AppColors.whiteColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 14.h),
                        BlocBuilder<LoginCubit, LoginState>(
                          buildWhen: (LoginState previous, LoginState current) =>
                              previous.status != current.status,
                          builder: (BuildContext context, LoginState state) {
                            return CustomElevatedButton(
                              text: 'Login',
                              onPressed: _submit,
                              backgroundColor: AppColors.whiteColor,
                              textStyle: AppStyles.semi20Primary.copyWith(
                                fontSize: 16.sp,
                              ),
                              height: 50.h,
                              borderRadius: 12.r,
                              isLoading: state.isLoading,
                            );
                          },
                        ),
                        BlocBuilder<LoginCubit, LoginState>(
                          buildWhen: (LoginState previous, LoginState current) =>
                              previous.errorMessage != current.errorMessage ||
                              previous.status != current.status,
                          builder: (BuildContext context, LoginState state) {
                            if (!state.hasError) return const SizedBox.shrink();
                            return Padding(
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
                            );
                          },
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 24.h),
                      child: Center(
                        child: GestureDetector(
                          onTap: _onCreateAccount,
                          behavior: HitTestBehavior.opaque,
                          child: Text.rich(
                            TextSpan(
                              children: <InlineSpan>[
                                const TextSpan(text: "Don't have an account? "),
                                TextSpan(
                                  text: 'Create Account',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                            style: AppStyles.regular12Text.copyWith(
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

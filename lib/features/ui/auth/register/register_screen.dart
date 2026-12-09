import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:e_commerce_app/core/api/api_service.dart';
import 'package:e_commerce_app/core/utils/app_assets.dart';
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/core/utils/validators.dart';
import 'package:e_commerce_app/features/ui/widgets/custom_elevated_button.dart';
import 'package:e_commerce_app/features/ui/widgets/custom_text_form_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
Future<void> _onSignUp() async {
  FocusScope.of(context).unfocus();

  if (!_formKey.currentState!.validate()) return;

  setState(() {
    _isLoading = true;
  });

  try {
    final response = await ApiService.register(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
      rePassword: _confirmPasswordController.text,
      phone: _phoneController.text.trim(),
    );

    final decoded = jsonDecode(response.body);

    String message = 'Something went wrong';

    if (decoded is Map) {
      message = decoded['message']?.toString() ?? message;
    }

    if (!mounted) return;

    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
        ),
      );
    }
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Connection error: $e'),
        backgroundColor: Colors.red,
      ),
    );
  } finally {
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 24.h),
                  Center(
                    child: Image.asset(
                      AppAssets.routeLogo,
                      width: 115.w,
                      height: 115.w,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: 16.h),

                  _label('Full Name'),
                  CustomTextFormField(
                    controller: _nameController,
                    hintText: 'enter your full name',
                    hintStyle: AppStyles.light18HintText,
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    validator: AppValidators.validateFullName,
                  ),
                  SizedBox(height: 24.h),

                  _label('Mobile Number'),
                  CustomTextFormField(
                    controller: _phoneController,
                    hintText: 'enter your mobile number',
                    hintStyle: AppStyles.light18HintText,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    validator: AppValidators.validatePhoneNumber,
                  ),
                  SizedBox(height: 24.h),

                  _label('E-mail address'),
                  CustomTextFormField(
                    controller: _emailController,
                    hintText: 'example@gmail.com',
                    hintStyle: AppStyles.light18HintText,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: AppValidators.validateEmail,
                  ),
                  SizedBox(height: 24.h),

          _label('Password'),
CustomTextFormField(
  controller: _passwordController,
  hintText: 'enter your password',
  hintStyle: AppStyles.light18HintText,
  isPassword: true,
  keyboardType: TextInputType.visiblePassword,
  textInputAction: TextInputAction.next,
  validator: AppValidators.validatePassword,
),
SizedBox(height: 24.h),

_label('Confirm Password'),
CustomTextFormField(
  controller: _confirmPasswordController,
  hintText: 'confirm your password',
  hintStyle: AppStyles.light18HintText,
  isPassword: true,
  keyboardType: TextInputType.visiblePassword,
  textInputAction: TextInputAction.done,
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }

    if (value != _passwordController.text) {
      return 'Passwords do not match';
    }

    return null;
  },
  onFieldSubmitted: (_) => _onSignUp(),
),
SizedBox(height: 40.h),
CustomElevatedButton(
  text: 'Sign up',
  width: double.infinity,
  backgroundColor: AppColors.whiteColor,
  textStyle: AppStyles.semi20Primary,
  onPressed: _isLoading ? null : _onSignUp,
  isLoading: _isLoading,
),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: EdgeInsets.only(bottom: 12.h),
    child: Text(text, style: AppStyles.regular18White),
  );
}

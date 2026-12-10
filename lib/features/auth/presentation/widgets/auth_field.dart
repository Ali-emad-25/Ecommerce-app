import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../ui/widgets/custom_text_form_field.dart';

/// Mono uppercase label + the shared [CustomTextFormField] styled for auth.
class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    this.validator,
    this.prefixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction,
    this.onChanged,
    this.onFieldSubmitted,
    this.trailingLabel,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  /// Shown at the end of the label row (e.g. "Forgot password?").
  final Widget? trailingLabel;

  static Widget icon(IconData data) =>
      Icon(data, size: 20, color: AppColors.authTextMuted);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label.toUpperCase(), style: AppStyles.fieldLabel),
            if (trailingLabel != null) trailingLabel!,
          ],
        ),
        const SizedBox(height: 8),
        CustomTextFormField(
          controller: controller,
          validator: validator,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
          hintText: hint,
          hintStyle: AppStyles.fieldHint,
          textStyle: AppStyles.fieldInput,
          prefixIcon: prefixIcon,
          isPassword: isPassword,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          filledColor: AppColors.authFieldFill,
          borderColor: Colors.transparent,
          focusedBorderColor: AppColors.brandBlue,
        ),
      ],
    );
  }
}
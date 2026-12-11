import 'package:flutter/material.dart';

import '../../../../core/theme/auth_colors.dart';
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

  /// Leading icon that follows the current theme.
  static Widget icon(IconData data) {
    return Builder(
      builder: (context) =>
          Icon(data, size: 20, color: context.auth.textMuted),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.auth;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label.toUpperCase(), style: c.labelStyle),
            ?trailingLabel,
          ],
        ),
        const SizedBox(height: 8),
        CustomTextFormField(
          controller: controller,
          validator: validator,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
          hintText: hint,
          hintStyle: c.hintStyle,
          textStyle: c.inputStyle,
          prefixIcon: prefixIcon,
          isPassword: isPassword,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          filledColor: c.fieldFill,
          borderColor: Colors.transparent,
          focusedBorderColor: c.brand,
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';

import '../../../../core/theme/auth_colors.dart';
import '../../../ui/widgets/custom_elevated_button.dart';

class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key, required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final c = context.auth;

    return CustomElevatedButton(
      text: 'Continue with Google',
      onPressed: onPressed,
      backgroundColor: c.tabTrack,
      textStyle: c.buttonDarkStyle,
      width: double.infinity,
      height: 48,
      borderRadius: 14,
      // Placeholder "G" - swap for the real Google logo asset later.
      leading: const Text(
        'G',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: Color(0xFF4285F4),
        ),
      ),
    );
  }
}
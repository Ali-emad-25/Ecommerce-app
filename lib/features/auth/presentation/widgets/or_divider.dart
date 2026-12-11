import 'package:flutter/material.dart';

import '../../../../core/theme/auth_colors.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.auth;

    return Row(
      children: [
        Expanded(child: Divider(color: c.border, height: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('OR', style: c.labelStyle),
        ),
        Expanded(child: Divider(color: c.border, height: 1)),
      ],
    );
  }
}
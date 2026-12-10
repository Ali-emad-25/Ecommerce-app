import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';

class PasswordStrengthBar extends StatelessWidget {
  const PasswordStrengthBar({super.key, required this.password});

  final String password;

  /// 0 = empty, 1 = weak, 2 = medium, 3 = strong.
  static int score(String v) {
    if (v.isEmpty) return 0;
    var s = 0;
    if (v.length >= 8) s++;
    if (RegExp(r'[a-z]').hasMatch(v) && RegExp(r'[A-Z]').hasMatch(v)) s++;
    if (RegExp(r'[0-9]').hasMatch(v) && RegExp(r'[^A-Za-z0-9]').hasMatch(v)) {
      s++;
    }
    return s == 0 ? 1 : s;
  }

  @override
  Widget build(BuildContext context) {
    final s = score(password);
    final Color active = s == 1
        ? AppColors.redColor
        : s == 2
            ? AppColors.orangeColor
            : AppColors.greenColor;

    return Row(
      children: List.generate(3, (i) {
        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 4,
            margin: EdgeInsets.only(right: i == 2 ? 0 : 6),
            decoration: BoxDecoration(
              color: i < s ? active : AppColors.authTabTrack,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        );
      }),
    );
  }
}
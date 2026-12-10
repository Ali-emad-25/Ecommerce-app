import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_styles.dart';

/// "01 · EMAIL / 02 · VERIFY" progress header of the reset-password flow.
class StepIndicator extends StatelessWidget {
  const StepIndicator({
    super.key,
    required this.currentStep,
    this.labels = const ['Email', 'Verify'],
  });

  /// Zero based: 0 = first step.
  final int currentStep;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(labels.length, (i) {
        final reached = i <= currentStep;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: i == labels.length - 1 ? 0 : 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 3,
                  decoration: BoxDecoration(
                    color: reached ? AppColors.brandBlue : AppColors.authTabTrack,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '0${i + 1} · ${labels[i].toUpperCase()}',
                  style: AppStyles.fieldLabel.copyWith(
                    color: reached ? AppColors.brandBlue : AppColors.authTextMuted,
                    fontWeight: reached ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
import 'package:flutter/material.dart';

import '../../../../core/theme/auth_colors.dart';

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
    final c = context.auth;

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
                    color: reached ? c.brand : c.tabTrack,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '0${i + 1} · ${labels[i].toUpperCase()}',
                  style: c.labelStyle.copyWith(
                    color: reached ? c.brand : c.textMuted,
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
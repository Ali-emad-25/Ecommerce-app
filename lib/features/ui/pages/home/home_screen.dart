import 'package:flutter/material.dart';

import '../../../../core/theme/auth_colors.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../auth/presentation/widgets/auth_icon_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.auth;

    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: Stack(
          children: [
            const Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: ThemeToggleButton(),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 64,
                    color: AppColors.greenColor,
                  ),
                  const SizedBox(height: 16),
                  Text("You're in!", style: c.titleStyle),
                  const SizedBox(height: 8),
                  Text('Home page coming soon.', style: c.subtitleStyle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../../../../core/theme/auth_colors.dart';
import 'auth_card.dart';
import 'auth_icon_button.dart';
import 'prime_logo.dart';

/// Shared page chrome for every auth screen: background, logo (+ optional
/// back button), theme toggle, title, subtitle and the card holding [child].
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.onBack,
  });

  final String title;
  final String subtitle;
  final Widget child;

  /// When not null a back button is shown at the top-left.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final c = context.auth;

    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                children: [
                  _Header(onBack: onBack),
                  const SizedBox(height: 22),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: c.titleStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: c.subtitleStyle,
                  ),
                  const SizedBox(height: 22),
                  AuthCard(child: child),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({this.onBack});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (onBack != null)
            Align(
              alignment: Alignment.centerLeft,
              child: AuthIconButton(
                icon: Icons.arrow_back_rounded,
                onTap: onBack!,
              ),
            ),
          const PrimeLogo(),
          const Align(
            alignment: Alignment.centerRight,
            child: ThemeToggleButton(),
          ),
        ],
      ),
    );
  }
}
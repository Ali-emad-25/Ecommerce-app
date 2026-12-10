import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../cubit/login/login_cubit.dart';
import '../cubit/register/register_cubit.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_tab_switcher.dart';
import '../widgets/sign_in_form.dart';
import '../widgets/sign_up_form.dart';

/// Sign In + Create Account on one screen (tab switcher), as in the design.
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, this.initialIndex = 0});

  /// 0 = Sign In, 1 = Create Account
  final int initialIndex;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late int _index = widget.initialIndex;

  bool get _isSignIn => _index == 0;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginCubit>(create: (_) => getIt<LoginCubit>()),
        BlocProvider<RegisterCubit>(create: (_) => getIt<RegisterCubit>()),
      ],
      child: AuthScaffold(
        title: _isSignIn ? 'Welcome back' : 'Create your account',
        subtitle: _isSignIn
            ? 'Sign in to access your bag, saved pieces, and orders.'
            : 'Join PRIME for curated drops and 2-day delivery.',
        child: Column(
          children: [
            AuthTabSwitcher(
              index: _index,
              onChanged: (i) => setState(() => _index = i),
            ),
            const SizedBox(height: 20),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _isSignIn
                  ? const SignInForm(key: ValueKey('sign-in'))
                  : const SignUpForm(key: ValueKey('sign-up')),
            ),
          ],
        ),
      ),
    );
  }
}
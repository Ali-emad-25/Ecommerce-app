import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/di/service_locator.dart';
import 'core/theme/theme_cubit.dart';
import 'core/utils/app_routes.dart';
import 'core/utils/app_theme.dart';
import 'features/auth/presentation/screens/auth_screen.dart';
import 'features/auth/presentation/screens/forgot_password_screen.dart';
import 'features/auth/presentation/screens/reset_password_screen.dart';
import 'features/auth/presentation/screens/verify_code_screen.dart';
import 'features/ui/pages/home/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(const EcommerceApp());
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ThemeCubit>(
      create: (_) => ThemeCubit(),
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'PRIME',
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeMode,
                initialRoute: AppRoutes.loginRoute,
                routes: {
                  AppRoutes.loginRoute: (context) =>
                      const AuthScreen(initialIndex: 0),
                  AppRoutes.registerRoute: (context) =>
                      const AuthScreen(initialIndex: 1),
                  AppRoutes.forgotPasswordRoute: (context) =>
                      const ForgotPasswordScreen(),
                  AppRoutes.verifyCodeRoute: (context) =>
                      const VerifyCodeScreen(),
                  AppRoutes.resetPasswordRoute: (context) =>
                      const ResetPasswordScreen(),
                  AppRoutes.homeRoute: (context) => const HomeScreen(),
                },
              );
            },
          );
        },
      ),
    );
  }
}
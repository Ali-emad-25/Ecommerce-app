import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/di/service_locator.dart';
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
    // ScreenUtilInit stays because the store widgets (product card, cart...)
    // use .w/.h/.sp. The auth screens use plain logical pixels.
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'PRIME',
          theme: AppTheme.lightTheme,
          initialRoute: AppRoutes.loginRoute,
          routes: {
            AppRoutes.loginRoute: (context) => const AuthScreen(initialIndex: 0),
            AppRoutes.registerRoute: (context) =>
                const AuthScreen(initialIndex: 1),
            AppRoutes.forgotPasswordRoute: (context) =>
                const ForgotPasswordScreen(),
            AppRoutes.verifyCodeRoute: (context) => const VerifyCodeScreen(),
            AppRoutes.resetPasswordRoute: (context) =>
                const ResetPasswordScreen(),
            AppRoutes.homeRoute: (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
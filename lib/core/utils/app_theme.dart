import 'package:flutter/material.dart';

import '../theme/auth_colors.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = _build(Brightness.light, AuthColors.light);
  static final ThemeData darkTheme = _build(Brightness.dark, AuthColors.dark);

  static ThemeData _build(Brightness brightness, AuthColors c) {
    final isDark = brightness == Brightness.dark;

    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.brandBlue,
      brightness: brightness,
    ).copyWith(
      primary: isDark ? c.brand : AppColors.brandBlue,
      surface: c.background,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      primaryColor: c.brand,
      scaffoldBackgroundColor: c.background,
      textSelectionTheme: TextSelectionThemeData(cursorColor: c.brand),
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        foregroundColor: c.textDark,
        elevation: 0,
        centerTitle: false,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        showUnselectedLabels: false,
        showSelectedLabels: false,
        elevation: 0,
      ),
      extensions: <ThemeExtension<dynamic>>[c],
    );
  }
}
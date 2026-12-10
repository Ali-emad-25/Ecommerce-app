import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primaryColor: AppColors.brandBlue,
    scaffoldBackgroundColor: AppColors.authBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.brandBlue,
      primary: AppColors.brandBlue,
      surface: AppColors.authBackground,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.authBackground,
      foregroundColor: AppColors.authTextDark,
      elevation: 0,
      centerTitle: false,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      showUnselectedLabels: false,
      showSelectedLabels: false,
      elevation: 0,
    ),
  );
}
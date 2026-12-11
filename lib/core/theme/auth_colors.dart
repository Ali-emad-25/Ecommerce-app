import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/app_colors.dart';

/// Colors + text styles of the PRIME auth design for light and dark mode.
/// Read them anywhere with `context.auth`.
@immutable
class AuthColors extends ThemeExtension<AuthColors> {
  const AuthColors({
    required this.background,
    required this.card,
    required this.border,
    required this.fieldFill,
    required this.tabTrack,
    required this.tabSelected,
    required this.textDark,
    required this.textMuted,
    required this.hint,
    required this.brand,
    required this.logoStem,
  });

  final Color background;
  final Color card;
  final Color border;
  final Color fieldFill;
  final Color tabTrack;
  final Color tabSelected;
  final Color textDark; // main text
  final Color textMuted; // secondary text
  final Color hint;
  final Color brand; // links / selected tab / active step
  final Color logoStem;

  static const AuthColors light = AuthColors(
    background: AppColors.authBackground,
    card: AppColors.whiteColor,
    border: AppColors.authBorder,
    fieldFill: AppColors.authFieldFill,
    tabTrack: AppColors.authTabTrack,
    tabSelected: AppColors.authTabSelected,
    textDark: AppColors.authTextDark,
    textMuted: AppColors.authTextMuted,
    hint: AppColors.authHint,
    brand: AppColors.brandBlue,
    logoStem: AppColors.logoNavy,
  );

  static const AuthColors dark = AuthColors(
    background: Color(0xFF0E1014),
    card: Color(0xFF171A20),
    border: Color(0xFF2A2F3A),
    fieldFill: Color(0xFF1F232B),
    tabTrack: Color(0xFF1F232B),
    tabSelected: Color(0xFF2A3A6B),
    textDark: Color(0xFFF2F4F7),
    textMuted: Color(0xFF9AA3B2),
    hint: Color(0xFF6B7482),
    brand: Color(0xFF7C9BFF),
    logoStem: Color(0xFFF2F4F7),
  );

  // ---------------- text styles ----------------
  TextStyle get titleStyle => GoogleFonts.spaceGrotesk(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: textDark,
      );

  TextStyle get subtitleStyle => GoogleFonts.plusJakartaSans(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: textMuted,
      );

  TextStyle get labelStyle => GoogleFonts.jetBrainsMono(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 1,
        color: textMuted,
      );

  TextStyle get inputStyle => GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textDark,
      );

  TextStyle get hintStyle => GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: hint,
      );

  TextStyle get linkStyle => GoogleFonts.plusJakartaSans(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: brand,
      );

  TextStyle get buttonDarkStyle => GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textDark,
      );

  TextStyle get otpStyle => GoogleFonts.spaceGrotesk(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: textDark,
      );

  // ---------------- ThemeExtension ----------------
  @override
  AuthColors copyWith({
    Color? background,
    Color? card,
    Color? border,
    Color? fieldFill,
    Color? tabTrack,
    Color? tabSelected,
    Color? textDark,
    Color? textMuted,
    Color? hint,
    Color? brand,
    Color? logoStem,
  }) {
    return AuthColors(
      background: background ?? this.background,
      card: card ?? this.card,
      border: border ?? this.border,
      fieldFill: fieldFill ?? this.fieldFill,
      tabTrack: tabTrack ?? this.tabTrack,
      tabSelected: tabSelected ?? this.tabSelected,
      textDark: textDark ?? this.textDark,
      textMuted: textMuted ?? this.textMuted,
      hint: hint ?? this.hint,
      brand: brand ?? this.brand,
      logoStem: logoStem ?? this.logoStem,
    );
  }

  @override
  AuthColors lerp(ThemeExtension<AuthColors>? other, double t) {
    if (other is! AuthColors) return this;
    return AuthColors(
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      border: Color.lerp(border, other.border, t)!,
      fieldFill: Color.lerp(fieldFill, other.fieldFill, t)!,
      tabTrack: Color.lerp(tabTrack, other.tabTrack, t)!,
      tabSelected: Color.lerp(tabSelected, other.tabSelected, t)!,
      textDark: Color.lerp(textDark, other.textDark, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      hint: Color.lerp(hint, other.hint, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      logoStem: Color.lerp(logoStem, other.logoStem, t)!,
    );
  }
}

extension AuthThemeX on BuildContext {
  AuthColors get auth =>
      Theme.of(this).extension<AuthColors>() ?? AuthColors.light;
}
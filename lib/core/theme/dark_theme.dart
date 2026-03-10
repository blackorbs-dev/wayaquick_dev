import 'package:flutter/material.dart';
import 'app_palette.dart';
import 'app_colors.dart';
import 'text_theme.dart';
import 'theme_extensions.dart';

/// Dark theme configuration
ThemeData get darkTheme {
  final colors = darkColors;

  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Lato',
    brightness: Brightness.dark,
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: const Color(0xFFFF8F73), // Lighter primary for dark mode
      onPrimary: AppPalette.darkBackground,
      primaryContainer: const Color(0xFFFFE4D9),
      secondary: AppPalette.lightBlue,
      onSecondary: AppPalette.darkBackground,
      surface: AppPalette.darkSurface,
      onSurface: AppPalette.white,
      error: const Color(0xFFFF8F73),
      onError: AppPalette.darkBackground,
    ),
    scaffoldBackgroundColor: colors.scaffoldBackground,
    extensions: [colors],
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: colors.appBarBackground,
      foregroundColor: AppPalette.white,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colors.button,
        foregroundColor: colors.buttonText,
      ),
    ),
    dividerTheme: DividerThemeData(color: colors.divider),
    inputDecorationTheme: colors.inputDecorationTheme,
  );
}

/// Dark theme color values
AppColors get darkColors => const AppColors(
  primary: Color(0xFFFF8F73), // Adjusted for dark mode visibility
  onPrimary: Color(0xFF1A1A1A),
  primaryContainer: Color(0xFFFFE4D9),
  secondary: Color(0xFF586BFF),
  background: Color(0xFF1A1A1A),
  onBackground: AppPalette.white,
  surface: Color(0xFF2C2C2C),
  surfaceVariant: Color(0xFF1C2039),
  scaffoldBackground: Color(0xFF1C2039),
  error: Color(0xFFFF8F73),
  success: Color(0xFFA6FF8F),
  warning: Color(0xFFFFB347),
  textPrimary: AppPalette.white,
  textSecondary: Color(0xFFBDBDBD),
  textMuted: Color(0xFFBDBDBD),
  button: Color(0xFF8AB2D9),
  buttonText: Color(0xFF1A1A1A),
  divider: Color(0xFF4F4F4F),
  border: Color(0xFF2C2C2C),
  fadedPrimary: Color(0xFFFFE4D9),
  fadedBlue: Color(0xFF2C2C2C),
  qrBackground: Color(0xFF586BFF),
  appBarBackground: Color(0xFF1C2039),
);
import 'package:flutter/material.dart';
import 'app_palette.dart';
import 'app_colors.dart';
import 'text_theme.dart';
import 'theme_extensions.dart';

/// Light theme configuration
ThemeData get lightTheme {
  final colors = lightColors;

  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Lato',
    brightness: Brightness.light,
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryContainer,
      secondary: colors.secondary,
      onSecondary: colors.onPrimary,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      error: colors.error,
      onError: colors.onPrimary,
    ),
    scaffoldBackgroundColor: colors.scaffoldBackground,
    extensions: [colors],
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: colors.appBarBackground,
      foregroundColor: colors.onPrimary,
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

/// Light theme color values
AppColors get lightColors => const AppColors(
  primary: AppPalette.primary,
  onPrimary: AppPalette.white,
  primaryContainer: AppPalette.primaryLight,
  secondary: AppPalette.blue,
  background: AppPalette.white,
  onBackground: AppPalette.black,
  surface: AppPalette.white,
  surfaceVariant: AppPalette.lightGray,
  scaffoldBackground: AppPalette.whiteV2,
  error: AppPalette.error,
  success: AppPalette.success,
  warning: AppPalette.deepSaffron,
  textPrimary: AppPalette.black,
  textSecondary: AppPalette.grey,
  textMuted: AppPalette.gray,
  button: AppPalette.blue,
  buttonText: AppPalette.white,
  divider: AppPalette.platinum,
  border: AppPalette.lightGrayV2,
  fadedPrimary: Color(0xFFFFCFBB),
  fadedBlue: AppPalette.fadedBlue,
  qrBackground: AppPalette.white,
  appBarBackground: AppPalette.blue,
);
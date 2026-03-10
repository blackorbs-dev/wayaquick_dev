import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'light_theme.dart';
import 'text_theme.dart';

extension ThemeX on BuildContext {
  /// Returns the current [AppColors] extension from the theme.
  AppColors get colors => Theme.of(this).extension<AppColors>() ?? lightColors;

  TextTheme get textStyles => Theme.of(this).textTheme;
}

extension ThemeX2 on AppColors {
  InputDecorationTheme get inputDecorationTheme => InputDecorationTheme(
        isDense: true,
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: textMuted,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: primary),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: error),
        ),
  );
}
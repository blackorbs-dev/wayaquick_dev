import 'package:flutter/material.dart';

/// Theme-specific color extension for Flutter's ThemeData.
///
/// Usage:
/// ```dart
/// final colors = Theme.of(context).extension<AppColors>()!;
/// ```
@immutable
class AppColors extends ThemeExtension<AppColors> {
  // Brand
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color secondary;

  // Backgrounds
  final Color background;
  final Color onBackground;
  final Color surface;
  final Color surfaceVariant;
  final Color scaffoldBackground;

  // Semantic
  final Color error;
  final Color success;
  final Color warning;

  // Text
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;

  // UI Elements
  final Color button;
  final Color buttonText;
  final Color divider;
  final Color border;

  // Special
  final Color fadedPrimary;
  final Color fadedBlue;
  final Color qrBackground;
  final Color appBarBackground;

  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.secondary,
    required this.background,
    required this.onBackground,
    required this.surface,
    required this.surfaceVariant,
    required this.scaffoldBackground,
    required this.error,
    required this.success,
    required this.warning,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.button,
    required this.buttonText,
    required this.divider,
    required this.border,
    required this.fadedPrimary,
    required this.fadedBlue,
    required this.qrBackground,
    required this.appBarBackground,
  });

  @override
  AppColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? secondary,
    Color? background,
    Color? onBackground,
    Color? surface,
    Color? surfaceVariant,
    Color? scaffoldBackground,
    Color? error,
    Color? success,
    Color? warning,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? button,
    Color? buttonText,
    Color? divider,
    Color? border,
    Color? fadedPrimary,
    Color? fadedBlue,
    Color? qrBackground,
    Color? appBarBackground,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      secondary: secondary ?? this.secondary,
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      error: error ?? this.error,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      button: button ?? this.button,
      buttonText: buttonText ?? this.buttonText,
      divider: divider ?? this.divider,
      border: border ?? this.border,
      fadedPrimary: fadedPrimary ?? this.fadedPrimary,
      fadedBlue: fadedBlue ?? this.fadedBlue,
      qrBackground: qrBackground ?? this.qrBackground,
      appBarBackground: appBarBackground ?? this.appBarBackground,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryContainer: Color.lerp(primaryContainer, other.primaryContainer, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      background: Color.lerp(background, other.background, t)!,
      onBackground: Color.lerp(onBackground, other.onBackground, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      scaffoldBackground: Color.lerp(scaffoldBackground, other.scaffoldBackground, t)!,
      error: Color.lerp(error, other.error, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      button: Color.lerp(button, other.button, t)!,
      buttonText: Color.lerp(buttonText, other.buttonText, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      border: Color.lerp(border, other.border, t)!,
      fadedPrimary: Color.lerp(fadedPrimary, other.fadedPrimary, t)!,
      fadedBlue: Color.lerp(fadedBlue, other.fadedBlue, t)!,
      qrBackground: Color.lerp(qrBackground, other.qrBackground, t)!,
      appBarBackground: Color.lerp(appBarBackground, other.appBarBackground, t)!,
    );
  }

  // Legacy helper methods for backward compatibility
  static Color getShade(Color color, {bool darker = false, double value = .1}) {
    assert(value >= 0 && value <= 1, 'shade values must be between 0 and 1');
    final hsl = HSLColor.fromColor(color);
    final hslDark = hsl.withLightness(
      (darker ? (hsl.lightness - value) : (hsl.lightness + value))
          .clamp(0.0, 1.0),
    );
    return hslDark.toColor();
  }

  static MaterialColor getMaterialColorFromColor(Color color) {
    return MaterialColor(color.toARGB32(), {
      50: getShade(color, value: 0.5),
      100: getShade(color, value: 0.4),
      200: getShade(color, value: 0.3),
      300: getShade(color, value: 0.2),
      400: getShade(color, value: 0.1),
      500: color,
      600: getShade(color, value: 0.1, darker: true),
      700: getShade(color, value: 0.15, darker: true),
      800: getShade(color, value: 0.2, darker: true),
      900: getShade(color, value: 0.25, darker: true),
    });
  }
}
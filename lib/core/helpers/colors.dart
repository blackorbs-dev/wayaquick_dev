import 'package:flutter/material.dart';

/// Styles class holding app color information
/// and helper methods
class AppColors {
  /// App primary color
  static const Color primary = Color.fromRGBO(255,101,46 ,1);
  static const Color primary2 =  Color(0xFFFF4400);

  /// App secondary color
  static const Color secondary = Color.fromRGBO(255,101,46 ,1);

  /// App black color
  static const Color black = Color(0xff141414);

  /// Grey
  static const Color grayColor = Color(0xFF828282);
  static const Color lightGrayColor = Color(0xFFF4F4F4);

  /// App white color
  static const Color white = Color(0xffffffff);

  static const Color background = Color(0xFFFAFAFA);
  static const Color greenColor = Color(0xFF27AE60);

  /// Returns a shade of a [Color] from a double value
  ///
  /// The 'darker' boolean determines whether the shade
  /// should be .1 darker or lighter than the provided color
  static Color getShade(Color color, {bool darker = false, double value = .1}) {
    assert(value >= 0 && value <= 1, 'shade values must be between 0 and 1');

    final hsl = HSLColor.fromColor(color);
    final hslDark = hsl.withLightness(
      (darker ? (hsl.lightness - value) : (hsl.lightness + value))
          .clamp(0.0, 1.0),
    );

    return hslDark.toColor();
  }

  /// Returns a [MaterialColor] from a [Color] object
  static MaterialColor getMaterialColorFromColor(Color color) {
    final colorShades = <int, Color>{
      50: getShade(color, value: 0.5),
      100: getShade(color, value: 0.4),
      200: getShade(color, value: 0.3),
      300: getShade(color, value: 0.2),
      400: getShade(color, value: 0.1),
      500: color, //Primary value
      600: getShade(color, value: 0.1, darker: true),
      700: getShade(color, value: 0.15, darker: true),
      800: getShade(color, value: 0.2, darker: true),
      900: getShade(color, value: 0.25, darker: true),
    };
    return MaterialColor(color.value, colorShades);
  }
}

// light theme
Color brandColor = const Color(0xFF064A72);
Color brandColorLight = const  Color(0xFFedefff);
Color brandColorFaded = const Color(0xFFf4f4f4);
Color primaryColor =  const Color.fromRGBO(255,101,46 ,1);
Color grayColor = const Color(0xFF828282);
Color lightGrayColor = const Color(0xFFEDEDED);

// dark theme
Color brandColorD = const Color(0xFF586bff);
Color brandColorDark = const Color(0xFF131629);
Color brandColorDarkFaded = const Color(0xFF1c2039);

Color colorWhite = const Color(0xFFFFFFFF);
Color colorWhiteV2 = const Color(0xFFf4f4f4);

ColorScheme wayaLinksScheme = ColorScheme(
  primary: primaryColor, //defines primary
  // primaryVariant: brandColorLight,
  secondary: brandColorLight,
  // secondaryVariant: brandColorLight,
  surface: brandColorLight,
  background: brandColorLight,
  error: brandColorLight,
  onPrimary: brandColorLight,
  onSecondary: brandColorLight,
  onSurface: brandColorLight,
  onBackground: brandColorLight,
  onError: brandColorLight,
  brightness: Brightness.light,
);

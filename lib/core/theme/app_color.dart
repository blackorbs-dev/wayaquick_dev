import 'package:flutter/material.dart';

/// Styles class holding app color information
/// and helper methods
class AppColors {
  /// App primary color
  static const Color primary = Color.fromRGBO(255,101,46 ,1);

  /// App secondary color
  static const Color secondary =  Color.fromRGBO(255,101,46 ,1);

  /// App black color
  static const Color black = Color(0xff141414);

  /// Grey
  static const Color grayColor =  Color(0xFF828282);
  static const Color lightGrayColor =  Color(0xFFF4F4F4);


  /// App white color
  static const Color white = Color(0xffffffff);

  static const Color background = Color(0xFFFAFAFA);
  static const Color fadedPrimary = Color(0xFFFFCFBB);
  static const Color bostonUniRed = Color(0xFFC50000);
  static const Color darkChocolate = Color(0xFF410101);
  static const Color blue = Color(0xFF064A72);
  static const Color grey = Color(0xFF4F4F4F);
  static const Color platinum = Color(0xFFE5E5E5);
  static const Color onyx = Color(0xFF3C3C3A);
  static const Color deepSaffron = Color(0xFFF5A52F);
  static const Color spanishGray = Color(0xFF979999);
  static const Color limeGreen = Color(0xFF43CF49);
  static const Color iris = Color(0xFF4351CF);
  static const Color eucalyptus = Color(0xFF43CFB6);
  static const Color satinSheenGold = Color(0xFFCF9743);
  static const Color orangeSoda =  Color.fromRGBO(255,101,46 ,1);
  static const Color steelPink = Color(0xFFCF43CF);

  static const Color onPrimary = Color(0xFFFAFAFA);
  static const Color button = Color(0xFF064A72);
  static const Color onBackground = Color(0xFF000000);
  static const Color background1 = Color(0xFFFCFCFC);
  static const Color fadedBlue = Color(0xFFF1F7FA);
  static const Color purple = Color(0xFF064A72);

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
    Color  brandColor = const Color(0xFF064A72);
   Color brandColorLight = const Color(0xFFedefff);
   Color brandColorFaded = const Color(0xFFf4f4f4);
   Color primaryColor = const Color(0xFFFF6634);
   Color grayColor = const Color(0xFF828282);
   Color lightGrayColor = const Color(0xFFEDEDED);

// dark theme
   Color brandColorD = const Color(0xFF586bff);
   Color brandColorDark = const Color(0xFF131629);
   Color brandColorDarkFaded = const Color(0xFF1c2039);


   Color colorWhite = const Color(0xFFFFFFFF);
   Color colorWhiteV2 = const Color(0xFFf4f4f4);

  ColorScheme wayaLinksScheme = ColorScheme(
   primary: primaryColor,  //defines primary
  //  primaryVariant: brandColorLight,
   secondary: brandColorLight,
  //  secondaryVariant: brandColorLight,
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
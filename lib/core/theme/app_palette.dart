import 'package:flutter/material.dart';

/// Core color palette constants used across the app.
/// These are raw color values that don't change between themes.
abstract class AppPalette {

  // Brand Colors
  static const Color primary = Color.fromRGBO(255, 101, 46, 1);
  static const Color primary2 = Color(0xFFFF4400);
  static const Color primaryLight = Color.fromRGBO(255, 207, 187, 1);

  // Secondary/Accent
  static const Color secondary = Color(0xFFFC9D45);
  static const Color deepSaffron = Color(0xFFF5A52F);

  // Semantic Colors
  static const Color success = Color(0xFF27AE60);
  static const Color limeGreen = Color(0xFF43CF49);
  static const Color error = Color(0xFFC50000);
  static const Color bostonUniRed = Color(0xFFC50000);

  // Blues
  static const Color blue = Color(0xFF064A72);
  static const Color onboardingBlue = Color.fromRGBO(6, 74, 114, 1);
  static const Color lightBlue = Color(0xFF8AB2D9);
  static const Color fadedBlue = Color(0xFFF1F7FA);

  // Purples & Pinks
  static const Color iris = Color(0xFF4351CF);
  static const Color steelPink = Color(0xFFCF43CF);

  // Greens & Teals
  static const Color eucalyptus = Color(0xFF43CFB6);

  // Golds & Oranges
  static const Color satinSheenGold = Color(0xFFCF9743);
  static const Color orangeSoda = Color.fromRGBO(255, 101, 46, 1);

  // Neutrals - Light Theme Base
  static const Color white = Color(0xFFFFFFFF);
  static const Color whiteV2 = Color(0xFFF4F4F4);
  static const Color platinum = Color(0xFFE5E5E5);
  static const Color lightGray = Color(0xFFF4F4F4);
  static const Color lightGrayV2 = Color(0xFFE1E7EF);
  static const Color spanishGray = Color(0xFF979999);
  static const Color gray = Color(0xFF828282);
  static const Color grey = Color(0xFF4F4F4F);
  static const Color onyx = Color(0xFF3C3C3A);
  static const Color black = Color(0xFF141414);

  // Dark Theme Specific
  static const Color darkBackground = Color(0xFF1A1A1A);
  static const Color darkSurface = Color(0xFF2C2C2C);
  static const Color darkElevated = Color(0xFF131629);
  static const Color darkFaded = Color(0xFF1C2039);

  // Legacy/Deprecated mappings for migration
  static const Color darkChocolate = Color(0xFF410101);
  static const Color brandColor = Color(0xFF064A72);
  static const Color brandColorLight = Color(0xFFEDefff);
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../constants/dark_mode_helper.dart';

/// Styles class holding app text styles
class AppTextStyles {
  /// Font family string
  static const String fontFamily = 'Lato';
  static const String _font = 'Lato';

  /// Text style for large body text
  static const TextStyle bodyLg = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w300,
    fontFamily: fontFamily
  );

  /// Text style for body text
  static const TextStyle body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily
  );

  /// Text style for small body text
  static const TextStyle bodySm = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w300,
     fontFamily: fontFamily
  );

  /// Text style for extra small body text
  static const TextStyle bodyXs = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w300,
     fontFamily: fontFamily
  );

  /// Text style for heading 1 text
  static const TextStyle h1 = TextStyle(
    fontSize: 35,
    fontWeight: FontWeight.w700,
     fontFamily: fontFamily
  );

  /// Text style for heading 2 text
  static const TextStyle h2 = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.w400,
     fontFamily: fontFamily
  );

  /// Text style for heading 3 text
  static const TextStyle h3 = TextStyle(
    color: Colors.black,
    fontSize: 14,
    fontWeight: FontWeight.w700,
     fontFamily: fontFamily
  );

  /// Text style for heading 4 text
  static const TextStyle h4 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
     fontFamily: fontFamily
  );

  static  TextStyle bodyText1 = TextStyle(
    color: AppColors.platinum,
    fontFamily: _font,
    fontWeight: FontWeight.w500,
    fontSize: 16  * Get.textScaleFactor * 0.90,
  );
  static  TextStyle bodyText2 = TextStyle(
    fontFamily: _font,
    fontWeight: FontWeight.normal,
    color: getAppColor(Colors.black),
    fontSize: 15 * Get.textScaleFactor * 0.90,
  );
  static  TextStyle subtitle2 = TextStyle(
    fontFamily: _font,
    color: AppColors.platinum,
    fontWeight: FontWeight.w500,
    fontSize: 14 * Get.textScaleFactor * 0.90,
  );
  static  TextStyle caption = TextStyle(
    fontFamily: _font,
    fontWeight: FontWeight.w500,
    color: AppColors.platinum,
    fontSize: 12 * Get.textScaleFactor * 0.90,
  );
  static  TextStyle subtitle1 = TextStyle(
    fontFamily: _font,
    fontWeight: FontWeight.normal,
    color: AppColors.platinum,
    fontSize: 16 * Get.textScaleFactor * 0.90,
  );
  static  TextStyle headline5 = TextStyle(
    fontFamily: _font,
    fontWeight: FontWeight.w600,
    color: AppColors.platinum,
    fontSize: 20 * Get.textScaleFactor * 0.90,
  );
  static  TextStyle headline4 = TextStyle(
    fontFamily: _font,
    fontWeight: FontWeight.w600,
    color: AppColors.platinum,
    fontSize: 18 * Get.textScaleFactor * 0.90,
  );
  static  TextStyle headline6 = TextStyle(
    fontFamily: _font,
    color: AppColors.platinum,
    fontWeight: FontWeight.w600,
    fontSize: 24 * Get.textScaleFactor * 0.90,
  );
  static  TextStyle button = TextStyle(
    fontSize: 18 * Get.textScaleFactor * 0.90,
    fontWeight: FontWeight.w700,
    fontFamily: _font,
    color: AppColors.platinum,
  );
  static  TextStyle headline2 = TextStyle(
    fontSize: 34 * Get.textScaleFactor * 0.90,
    fontWeight: FontWeight.w500,
    color: AppColors.platinum,
    fontFamily: _font,
  );
}
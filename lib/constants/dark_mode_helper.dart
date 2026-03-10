import 'package:flutter/material.dart';

import '../core/network/my_pref.dart';
import 'app_colors.dart';

Color getAppColor(Color color) {
  var darkMode = MyPref.darkMode.val;
  if (darkMode) {
    if (color == AppColors.primary) {
      return DarkAppColors.primary;
    } else if (color == AppColors.onPrimary) {
      return DarkAppColors.onPrimary;
    } else if (color == AppColors.button) {
      return DarkAppColors.button;
    } else if (color == AppColors.onBackground) {
      return DarkAppColors.onBackground;
    } else if (color == AppColors.background) {
      return DarkAppColors.background;
    } else if (color == AppColors.background1) {
      return DarkAppColors.background1;
    } else if (color == AppColors.fadedPrimary) {
      return DarkAppColors.fadedPrimary;
    } else if (color == AppColors.bostonUniRed) {
      return DarkAppColors.bostonUniRed;
    } else if (color == AppColors.darkChocolate) {
      return DarkAppColors.darkChocolate;
    } else if (color == AppColors.blue) {
      return DarkAppColors.blue;
    } else if (color == AppColors.grey) {
      return DarkAppColors.grey;
    } else if (color == AppColors.platinum) {
      return DarkAppColors.platinum;
    } else if (color == AppColors.onyx) {
      return DarkAppColors.onyx;
    } else if (color == AppColors.deepSaffron) {
      return DarkAppColors.deepSaffron;
    } else if (color == AppColors.spanishGray) {
      return DarkAppColors.spanishGray;
    } else if (color == AppColors.limeGreen) {
      return DarkAppColors.limeGreen;
    } else if (color == AppColors.iris) {
      return DarkAppColors.iris;
    } else if (color == AppColors.eucalyptus) {
      return DarkAppColors.eucalyptus;
    } else if (color == AppColors.satinSheenGold) {
      return DarkAppColors.satinSheenGold;
    } else if (color == AppColors.orangeSoda) {
      return DarkAppColors.orangeSoda;
    } else if (color == AppColors.steelPink) {
      return DarkAppColors.steelPink;
    } else if (color == AppColors.fadedBlue) {
      return DarkAppColors.fadedBlue;
    } else if (color == AppColors.purple) {
      return DarkAppColors.purple;
    } else {
      return invert(color);
    }
  } else {
    return color;
  }
}


Brightness getAppBrightness(){
  var darkMode = MyPref.darkMode.val;
  if(darkMode){
    return Brightness.light;
  }
  return Brightness.dark;
}

Color invert(Color color) {
  final r = 255 - color.red;
  final g = 255 - color.green;
  final b = 255 - color.blue;

  return Color.fromARGB((color.opacity * 255).round(), r, g, b);
}
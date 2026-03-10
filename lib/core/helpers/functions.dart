import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../constants/colors.dart';
import '../../constants/dark_mode_helper.dart';
import 'colors.dart';
import 'dimensions.dart';

Color getBgColor(BuildContext context) {
  if (Theme.of(context).brightness == Brightness.light) {
    return colorWhite;
  }
  return brandColorDark;
}

const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
Random _rnd = Random();

String getRandomString(int length) =>
    String.fromCharCodes(Iterable.generate(length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));

String formatCurrency(value, {format = "#,##0.00"}) {
  var val = value is String ? double.parse(value) : value;
  final formatter = NumberFormat(format, "en_US");
  return formatter.format(val);
}

Future<File?> pickImageFromGallery() async {
  File? image;
  try {
    final pickedImage = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      print(pickedImage.name);
      image = File(pickedImage.path);
    }
  } catch (e) {
    Get.showSnackbar(
      GetSnackBar(
        title: 'Error',
        message: e.toString(),
        duration: const Duration(seconds: 4),
        backgroundColor: primaryColor,
      ),
    );
  }
  return image;
}

Color getFadedBgColor(BuildContext context) {
  if (Theme.of(context).brightness == Brightness.light) {
    return brandColorFaded;
  }
  return brandColorDarkFaded;
}

Color getScaffoldColor(BuildContext context) {
  if (Theme.of(context).brightness == Brightness.light) {
    return colorWhiteV2;
  }
  return brandColorDarkFaded;
}

Color getEventDetailAppBarBgColor(BuildContext context) {
  if (Theme.of(context).brightness == Brightness.light) {
    return brandColor;
  }
  return brandColorDarkFaded;
}

Color getTextColor(BuildContext context) {
  if (Theme.of(context).brightness == Brightness.light) {
    return brandColor;
  }
  return brandColorD;
}

Color getGreyTextColor(BuildContext context) {
  if (Theme.of(context).brightness == Brightness.light) {
    return grayColor;
  }
  return grayColor;
}

Color getQRCodeBgColor(BuildContext context) {
  if (Theme.of(context).brightness == Brightness.light) {
    return colorWhite;
  }
  return brandColorD;
}

Widget fieldLabel(String label, bool showRequiredSymbol, [bool bold = false]) {
  return Row(children: [
    Text(
      label,
      style: TextStyle(fontSize: 15, color: getAppColor(Colors.black), fontWeight: bold ? FontWeight.bold : null),
    ),
    SizedBox(
      width: size2.w,
    ),
    showRequiredSymbol
        ? const Text(
            "*",
            style: TextStyle(fontSize: 19, color: kPrimaryColor, fontWeight: FontWeight.w900),
          )
        : const SizedBox.shrink()
  ]);
}

TextStyle errorTextStyle = const TextStyle(
  fontSize: 10,
  color: Colors.red,
  letterSpacing: .2,
  fontWeight: FontWeight.bold,
);

extension EmailValidator on String {
  bool isValidEmailExt() {
    return RegExp(
            r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(this);
  }

  bool isValidLength() {
    return (length == 3 || length > 3) ? true : false;
  }

  String removePlus() {
    if (startsWith('+')) {
      return replaceRange(0, 1, '');
    }
    return this;
  }

  /// removed the +2340 and changes it to 234...
  String removeFirstZeroToCode() {
    var newValue = this;

    if (this[4] == '0') {
      newValue = replaceRange(0, 5, '234');
      return newValue;
    } else {
      return removePlus();
    }
  }
}

extension ExtString on String {
  bool get isValidEmail {
    final emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    return emailRegExp.hasMatch(this);
  }

  bool get isValidName {
    final nameRegExp = RegExp(r"^\s*([A-Za-z]{1,}([\.,] |[-']| ))+[A-Za-z]+\.?\s*$");
    return nameRegExp.hasMatch(this);
  }

  bool get isValidPassword {
    final passwordRegExp = RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\><*~]).{8,}/pre>');
    return passwordRegExp.hasMatch(this);
  }

  bool get isNotNull {
    return this != null;
  }

  bool get isValidPhone {
    final phoneRegExp = RegExp(r"^\+?0[0-9]{10}$");
    return phoneRegExp.hasMatch(this);
  }
}

extension E on String {
  String lastChars(int n) => substring(length - n);
}

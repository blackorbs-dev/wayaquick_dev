import 'package:flutter/material.dart';

import 'preloader_dialog.dart';

class Preloader {
  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: const Color(0x99000000),
      builder: (_) => const PreloaderDialog(),
    );
  }

  static void hide(BuildContext context, {bool rootNavigator = false}) {
    Navigator.of(context, rootNavigator: rootNavigator).pop();
  }
}
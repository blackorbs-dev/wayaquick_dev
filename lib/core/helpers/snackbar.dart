import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/dark_mode_helper.dart';
class WayaSnackBar {
  static errorSnackBar({required String message,   Widget? icon}) {
    Get.rawSnackbar(
      snackStyle: SnackStyle.FLOATING,
      message: message,
      messageText: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(
            width: Get.width / 1.85,
            child: Wrap(
              children: [
                Text(
                  message,
                  style: TextStyle(color: getAppColor(Colors.black)),
                ),
              ],
            ),
          ),
        ],
      ),
      margin: const EdgeInsets.all(24),
      snackPosition: SnackPosition.TOP,
      borderRadius: 8,
      icon: Icon(
        Icons.cancel,
        color: getAppColor(Colors.white),
      ),
      isDismissible: false,
      backgroundColor: getAppColor(Colors.black12),
    );
  }

  static noInternet({required String message, message2,   Widget? icon}) {
    Get.rawSnackbar(
      snackStyle: SnackStyle.GROUNDED,
      boxShadows: [
        const BoxShadow(
          color: Colors.grey,
          spreadRadius: 5,
          blurRadius: 5,
        )
      ],
      message: message,
      messageText: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(
            width: Get.width / 1.85,
            child: Wrap(
              children: [
                Text(
                  message + ' $message2',
                  style: TextStyle(
                    color: getAppColor(Colors.black87),
                    fontWeight: FontWeight.w400,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      margin: const EdgeInsets.all(24),
      snackPosition: SnackPosition.TOP,
      borderRadius: 8,
      icon: Icon(
        Icons.cancel,
        color: getAppColor(Colors.black87),
      ),
      isDismissible: false,
      backgroundColor: getAppColor(Colors.white),
    );
  }

  static successSnackBar({required String message, Widget? icon}) {
    return Get.rawSnackbar(
      snackStyle: SnackStyle.FLOATING,
      message: message,
      messageText: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: Get.width / 1.85,
            child: Wrap(
              children: [
                Text(
                  message,
                  style: TextStyle(color: getAppColor(Colors.white)),
                ),
              ],
            ),
          ),
        ],
      ),
      margin: const EdgeInsets.all(24),
      snackPosition: SnackPosition.TOP,
      borderRadius: 8,
      icon: Icon(
        Icons.check_circle_rounded,
        color: getAppColor(Colors.white),
      ),
      isDismissible: false,
      backgroundColor: Colors.green,
    );
  }
}

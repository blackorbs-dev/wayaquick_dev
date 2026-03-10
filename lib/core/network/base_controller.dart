import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/network/app_exception.dart';
import 'package:wayaquick/core/network/dialog_help.dart';

mixin BaseController {
  void handleError(error) {
    if (error is BadRequestException) {
      late String message;

      if (error.message.toString().contains('Validation Errors')) {
        message = error.url!;
      } else {
        message = error.message!;
      }

      DialogHelper.showErroDialog(description: message.toString());
    } else if (error is FetchDataException) {
      var message = error.message;
      //  showSnackBar(content: message!);
      DialogHelper.showErroDialog(description: message);
    } else if (error is ApiNotRespondingException) {
      DialogHelper.showErroDialog(description: 'Oops! It took longer to respond.');
    } else {
      DialogHelper.showErroDialog(
        title: 'Error',
        description: error.toString(),
      );
    }
  }

  String handleErrorMessage(e) {
    String errorMess = '';
    e is BadRequestException || e is FetchDataException || e is ApiNotRespondingException
        ? errorMess = e.message!
        : 'An error occurred';
    return errorMess;
  }

  void showFailureToast({required BuildContext context, required dynamic error}) {
    String? message;

    if (error is FetchDataException) {
      message = error.message;
    } else if (error is FormatException) {
      message = 'An error occured';
    } else {
      message = error.toString();
    }
  }

  void showSnackBar({required String content, String? title}) {
    Get.showSnackbar(
      GetSnackBar(
        title: title ?? 'Error',
        message: content,
        duration: const Duration(seconds: 3),
        backgroundColor: primaryColor,
      ),
    );
  }

  showLoading([String? message]) {
    DialogHelper.showLoading(message);
  }

  hideLoading() {
    DialogHelper.hideLoading();
  }
}

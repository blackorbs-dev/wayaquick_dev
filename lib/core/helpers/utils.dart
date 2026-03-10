// ignore_for_file: use_function_type_syntax_for_parameters

import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../constants/colors.dart';

const _chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
Random _rnd = Random();

Future<List<File>> pickImages({bool allowMultiple = true}) async {
  List<File> images = [];
  try {
    // var files = await FilePicker.platform.pickFiles(
    //   type: FileType.image,
    //   allowMultiple: allowMultiple,
    // );
    final pickedFile = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 30);
    if (pickedFile != null) {
      final imagefile = File(pickedFile.path);
      images.add(imagefile);
    }
  } catch (e) {
    debugPrint(e.toString());
  }
  return images;
}

String getRandomString(int length) => String.fromCharCodes(Iterable.generate(
    length, (_) => _chars.codeUnitAt(_rnd.nextInt(_chars.length))));



void showSnackBar({required String content, String? title}) {
  Get.snackbar(
    title ?? "Error",
    content,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: kPrimaryColor,
    colorText: Colors.white,
    margin: const EdgeInsets.all(12),
    duration: const Duration(seconds: 3),
  );
}


Future<File?> pickImageFromGallery() async {
  File? image;
  try {
    final pickedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
      image = File(pickedImage.path);
    }
  } catch (e) {
    Get.showSnackbar(
        GetSnackBar(
          title: 'Error',
          message: e.toString(),
          duration: const Duration(seconds: 4),
          backgroundColor: kPrimaryColor,
        ),
      );
  }
  return image;
}


  Color getTransColor(String data) {
    if (data == 'SUCCESSFUL') {
      return Colors.green;
    } else if (data == 'PENDING') {
      return Colors.yellow;
    } else if (data == 'ABANDONED') {
      return Colors.grey;
    } else if (data == 'INITIATED') {
      return const Color.fromARGB(255, 122, 117, 27);
    } else if (data == 'FAILED') {
      return Colors.red;
    } else if (data == 'DECLINED') {
      return Colors.blue;
    } else {
      return Colors.pink;
    }
  }
  Color getSettlementColor(String data){
     if(data == 'SETTLED') {
       return Colors.green;
     } else if( data == 'PENDING') {
       return Colors.yellow;
     } else {
       return Colors.pink;
     }
  }

  Color getDisputeColor(String data){
  if(data == 'CUSTOMER_WON') {
    return Colors.green;
  } else if (data == 'UNDER_REVIEW') {
    return Colors.yellow;
  } else if (data == 'RESPONSE_NEEDED') {
    return Colors.red;
  } else if (data == 'MERCHANT_WON') {
    return Colors.yellow;
  } else {
    return Colors.pink;
  }
  }

  String disputeResponse(String data) {
    if(data == 'CUSTOMER_WON') {
      return "CUSTOMER WON";
    } else if (data == 'RESPONSE_NEEDED') {
      return "RESPONSE NEEDED";
    } else if (data == 'MERCHANT_WON') {
      return "MERCHANT WON";
    } else if( data == 'UNDER_REVIEW') {
      return "UNDER REVIEW";
    } else {
      return "";
    }
  }

  String getSubscriptionType(String data) {
   if(data == "WEEKLY") {
     return "One-time Payment Link";
   }
   if(data == "MONTHLY" ) {
     return "Subscription";
   }
   // ignore: unnecessary_null_comparison
   if(data == "null") {
     return "One-time Payment Link";
   }

   return data;
  }

  String getPaymentLinkType(String data){
  if(data == "SUBSCRIPTION_PAYMENT_LINK") {
    return "Recurrent Payment Link";
  }
  if(data == "CUSTOMER_SUBSCRIPTION_PAYMENT_LINK") {
    return "One-time Payment Link";
  }
   return data;
  }


String formatMoney(String value) {
  final oCcy = NumberFormat("#,##0.00", "en_US");
  return oCcy.format(double.parse(value));
}
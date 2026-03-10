import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:wayaquick/core/helpers/all_config.dart';

import '../../constants/dark_mode_helper.dart';

class CustomError extends StatelessWidget {
  final FlutterErrorDetails errorDetails;

  const CustomError({
    Key? key,
    required this.errorDetails,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: getAppColor(Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(errorImageJpg),
            Text(
              kDebugMode ? errorDetails.summary.toString() : 'Oups! Something went wrong!',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: kDebugMode ? Colors.red : getAppColor(Colors.black),
                  fontWeight: FontWeight.bold,
                  fontSize: 21),
            ),
            const SizedBox(height: 12),
            Text(
              kDebugMode
                  ? 'https://docs.flutter.dev/testing/errors'
                  : "We encountered an error and we've notified our engineering team about it. Sorry for the inconvenience caused.",
              textAlign: TextAlign.center,
              style: TextStyle(color: getAppColor(Colors.black), fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

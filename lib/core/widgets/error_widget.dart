import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../helpers/all_config.dart';

class WayaErrorWidget extends StatelessWidget {
  const WayaErrorWidget({
    Key? key,
    required this.onRetry,
    required this.message,
  }) : super(key: key);

  final VoidCallback onRetry;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(message),
          const SizedBox(
            height: 10,
          ),
          SizedBox(
              width: Get.width * 0.5,
              child:
                  BtnElevated(onPressed: onRetry, child: const Text('Retry')))
        ],
      ),
    );
  }
}

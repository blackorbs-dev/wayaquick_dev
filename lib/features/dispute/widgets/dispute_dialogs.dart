import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';

import '../../../constants/dark_mode_helper.dart';

class Dialogs {
  static void acceptChargebackDialog(BuildContext context,
      {String title = 'Accept Chargeback?', String? description = 'Something went wrong', required Function proceed}) {
    Get.dialog(
      Dialog(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CustomSvg(assetName: warningSvg),
              const SizedBox(
                height: 10,
              ),
              Text(
                title,
                style: Get.textTheme.titleLarge,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Are you sure you want to accept\n'
                'chargeback? By accepting this, your\n'
                'money will be debited and the\n'
                'customer will be credited',
                textAlign: TextAlign.center,
                style: Get.textTheme.titleLarge?.copyWith(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              ElevatedButton(
                onPressed: () {
                  if (Get.isDialogOpen!) Get.back();
                },
                child: TextButton(
                  onPressed: (() {
                    Navigator.pop(context);
                    proceed();
                  }),
                  child: Text('Yes, Proceed', style: TextStyle(color: getAppColor(Colors.white))),
                ),
              ),
              TextButton(
                onPressed: (() {
                  proceed();
                  Navigator.pop(context);

                  // Get.to(() => const ForgotPassword());
                }),
                child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
              )
            ],
          ),
        ),
      ),
    );
  }

  static void rejectChargebackDialog(BuildContext context,
      {String title = 'Reject Chargeback', String? description = 'Something went wrong', required Function proceed}) {
    Get.dialog(
      Dialog(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: Get.textTheme.titleLarge,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Are you sure you want to reject\n'
                'chargeback?\n',
                textAlign: TextAlign.center,
                style: Get.textTheme.titleLarge?.copyWith(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              ElevatedButton(
                onPressed: () {
                  if (Get.isDialogOpen!) Get.back();
                },
                child: TextButton(
                  onPressed: (() {
                    Navigator.pop(context);
                    proceed();
                  }),
                  child: Text('Yes, Proceed', style: TextStyle(color: getAppColor(Colors.white))),
                ),
              ),
              TextButton(
                onPressed: (() {
                  proceed();
                  Navigator.pop(context);

                  // Get.to(() => const ForgotPassword());
                }),
                child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
              )
            ],
          ),
        ),
      ),
    );
  }
}

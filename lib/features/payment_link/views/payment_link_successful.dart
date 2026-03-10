import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/bottow_navbar.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/constants/colors.dart';

import '../../../constants/dark_mode_helper.dart';

class PaymentLinkSuccessful extends StatelessWidget {
  final String shortPaymentLink;
  const PaymentLinkSuccessful({Key? key, required this.shortPaymentLink}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
      ),
      backgroundColor: getAppColor(Colors.white),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20, top: 20, bottom: 50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomSvg(
              assetName: checkSvg,
              height: 200,
              width: 200,
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              'Payment Link Successfully Created!',
              style: TextStyle(
                color: getAppColor(Colors.black),
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 40,
            ),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Payment Link'),
                    GestureDetector(
                      onTap: () {
                        Clipboard.setData(
                          ClipboardData(text: shortPaymentLink),
                        ).then(
                            (value) => showSnackBar(content: 'Payment Link copied successfully!', title: 'Successful'));
                      },
                      child: const Icon(
                        Icons.copy,
                        size: 20,
                        color: kPrimaryColor,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                        child: Text(
                      shortPaymentLink.toString(),
                      style: const TextStyle(color: Colors.blue),
                    )),
                  ],
                ),
              ],
            ),
            Gap(Get.height * .04),
            NormalButtonWidget(
                buttonText: 'Continue',
                width: double.infinity,
                onpressed: () {
                  Get.offAll(() => const BottomBar());
                }),
          ],
        ),
      )),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/bottow_navbar.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/constants/colors.dart';

import '../../../constants/dark_mode_helper.dart';

class KycSuccessful extends StatelessWidget {
  const KycSuccessful({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        foregroundColor: getAppColor(Colors.white),
        title: const Text('Successful'),
        elevation: 1,
        backgroundColor: kPrimaryColor,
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
              height: 100,
              width: 100,
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              'Thank you for submitting your KYC with us!',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 30,
            ),
            const Text(
              'Your KYC is currently under review, we’ll get back to you in the next 24hrs. Kindly explore explore the dashboard with our test mode feature and see how your payment transactions processes.',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 40,
            ),
            NormalButtonWidget(
                buttonText: 'Explore Dashboard',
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

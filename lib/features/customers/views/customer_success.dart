import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/bottow_navbar.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/constants/colors.dart';

import '../../../constants/dark_mode_helper.dart';

class CustomerCreatedSuccessfully extends StatelessWidget {
  const CustomerCreatedSuccessfully({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        foregroundColor: getAppColor(Colors.black),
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
              height: 200,
              width: 200,
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              'Customer Successfully Created!',
              style: TextStyle(
                color: kOnboardingColor2,
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 40,
            ),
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

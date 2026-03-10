import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/views/login.dart';

import '../../../constants/dark_mode_helper.dart';

class PasswordResetSuccesful extends StatelessWidget {
  const PasswordResetSuccesful({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: getAppColor(Colors.white),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20, top: 20, bottom: 50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomSvg(
              assetName: wayaLockSvg,
              height: 200,
              width: 200,
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              'Your Password has been reset successfully',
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
                buttonText: 'Login',
                width: double.infinity,
                onpressed: () {
                  Get.offAll(() => const Login());
                }),
          ],
        ),
      )),
    );
  }
}

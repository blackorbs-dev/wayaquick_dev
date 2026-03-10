import 'package:flutter/material.dart';
import 'package:freshchat_sdk/freshchat_sdk.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/views/login.dart';

import '../../../constants/dark_mode_helper.dart';
import '../controller/auth_controller.dart';

class RegistrationSuccesful extends StatelessWidget {
  const RegistrationSuccesful({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _authController = Get.find<WayaQuickAuthController>();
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
              'Your Registration is successful. Please Login',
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
      floatingActionButton: Hero(
        tag: 'support',
        child: Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(180),
              color: kPrimaryColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8, right: 10, left: 10),
              child: InkWell(
                onTap: () {
                  Get.bottomSheet(
                      SupportBottomSheet(
                        onFirstTap: () {
                          Freshchat.showConversations();
                        },
                        onSecondTap: () async {
                          var phone = "tel:+23413300359";
                          Uri uri = Uri.parse(phone);
                          if (await canLaunchUrl(uri)) {
                            launchUrl(uri);
                          }
                        },
                        onThirdTap: () {
                          const url = "https://wayalinks.freshdesk.com/support/home";
                          var encoded = Uri.encodeFull(url);
                          _authController.launchURL(encoded);
                        },
                      ),
                      isScrollControlled: true);
                  //
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.contact_support_rounded, size: 20, color: getAppColor(Colors.white)),
                    const SizedBox(width: 4),
                    Text(
                      'Support',
                      style: TextStyle(
                        color: getAppColor(Colors.white),
                        fontWeight: FontWeight.normal,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

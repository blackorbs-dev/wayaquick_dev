// ignore_for_file: prefer__ructors
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/kyc/views/profile_information.dart';

import '../../constants/colors.dart';
import '../../constants/dark_mode_helper.dart';

void showComingSoon(BuildContext context) {
  showDialog(
      context: context,
      builder: (_) => AlertDialog(
            backgroundColor: getAppColor(Colors.white),
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
            content: Builder(
              builder: (context) {
                // Get available height and width of the build area of this widget. Make a choice depending on the size.
                var height = MediaQuery.of(context).size.height;
                var width = MediaQuery.of(context).size.width;

                return Container(
                    color: getAppColor(Colors.white),
                    height: height * 0.15,
                    width: width * 0.5,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomSvg(
                          assetName: failed,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text('Coming soon',
                            style:
                                TextStyle(color: getAppColor(Colors.black), fontSize: 14, fontWeight: FontWeight.w500))
                      ],
                    ));
              },
            ),
          ));
}

void showKYCDialog(BuildContext context) {
  showDialog(
      context: context,
      builder: (_) => AlertDialog(
            //backgroundColor: getAppColor(Colors.white),
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
            content: Builder(
              builder: (context) {
                // Get available height and width of the build area of this widget. Make a choice depending on the size.
                var height = MediaQuery.of(context).size.height;
                var width = MediaQuery.of(context).size.width;

                return SizedBox(
                    //color: getAppColor(Colors.white),
                    height: height * 0.25,
                    width: width * 0.5,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomSvg(
                          assetName: failed,
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Text(
                          'Sorry you need to complete KYC,\n'
                          'for your account to use live credentials.',
                          style: TextStyle(color: getAppColor(Colors.black), fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(const ProfileInformation());
                            //Get.to(UploadDocuments());
                          },
                          child: Text(
                            'Complete KYC',
                            style:
                                TextStyle(color: getAppColor(kPrimaryColor), fontSize: 16, fontWeight: FontWeight.w800),
                          ),
                        )
                      ],
                    ));
              },
            ),
          ));
}

void showWelcomeDialoge() {
  TextStyle dialogstyle = const TextStyle(fontSize: 22, fontFamily: 'Lato', fontWeight: FontWeight.w700);

  Get.defaultDialog(
      //barrierDismissible: false,
      title: "",
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            Image.asset(
              'assets/images/merchant2.png',
              height: 40,
              width: 40,
            ),
            const SizedBox(
              height: 10,
            ),
            const Text(
              'Welcome Merchant',
              style: TextStyle(fontSize: 22, fontFamily: 'Lato', fontWeight: FontWeight.w700),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              'Welcome to WayaPay',
              style: dialogstyle.copyWith(fontSize: 16, color: grey, fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              'Your business is currently in Tier Level 1. and account is in test mode, you can use integrate wayapay in test mode.',
              style: dialogstyle.copyWith(fontSize: 16, color: getAppColor(Colors.black), fontWeight: FontWeight.w400),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              'Kindly upgrade your tier level to activate live payment collection.',
              style: dialogstyle.copyWith(fontSize: 16, color: getAppColor(Colors.black), fontWeight: FontWeight.w400),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Expanded(
                  child: Flatbutton(
                    text: 'Skip for now',
                    onpressed: () {
                      Get.back();
                    },
                    textStyle: const TextStyle(fontSize: 10),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                    child: Flatbutton(
                  text: 'Complete KYC now',
                  onpressed: () {},
                  textStyle: const TextStyle(fontSize: 10),
                ))
              ],
            ),
            const SizedBox(
              height: 15,
            ),
          ],
        ),
      ),
      backgroundColor: getAppColor(Colors.white),
      titleStyle: TextStyle(color: getAppColor(Colors.black)),
      middleTextStyle: TextStyle(color: getAppColor(Colors.black)),
      radius: 10);
}

void paymentlinkDialog() {
  TextStyle dialogstyle = const TextStyle(fontSize: 22, fontFamily: 'Lato', fontWeight: FontWeight.w700);

  Get.defaultDialog(
      //barrierDismissible: false,
      title: "Choose link type",
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 10,
                  width: 10,
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'One time payment link',
                      // style: _textStyle(),
                    ),
                    Text(
                      'With One-time payment link, your customer will pay you on a single charge ',
                      // style: _textStyle(color: AppColors.grayColor)
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  child: const Text('Choose'),
                )
              ],
            ),
            const Text(
              'Welcome Merchant',
              style: TextStyle(fontSize: 22, fontFamily: 'Lato', fontWeight: FontWeight.w700),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              'Welcome to WayaPay',
              style: dialogstyle.copyWith(fontSize: 16, color: grey, fontWeight: FontWeight.w400),
            ),
            const SizedBox(
              height: 10,
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Expanded(
                  child: Flatbutton(
                    text: 'Skip for now',
                    onpressed: () {
                      Get.back();
                    },
                    textStyle: const TextStyle(fontSize: 10),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                    child: Flatbutton(
                  text: 'Complete KYC now',
                  onpressed: () {},
                  textStyle: const TextStyle(fontSize: 10),
                ))
              ],
            ),
            const SizedBox(
              height: 15,
            ),
          ],
        ),
      ),
      backgroundColor: getAppColor(Colors.white),
      titleStyle: TextStyle(color: getAppColor(Colors.black)),
      middleTextStyle: TextStyle(color: getAppColor(Colors.black)),
      radius: 10);
}

void showResendOtp(WayaQuickAuthController controller, String email) {
  TextStyle otpstyle = const TextStyle(fontSize: 14, fontFamily: 'Lato', fontWeight: FontWeight.w400);
  Get.defaultDialog(
      title: "",
      content: Column(
        children: [
          Column(
            children: [
              Text(
                'Get OTP',
                style: TextStyle(
                  color: getAppColor(Colors.black),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                'Dial *347*006*5# to get OTP',
                style: TextStyle(color: kPrimaryColor),
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                'Verify via email address',
                style: TextStyle(color: kPrimaryColor),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'If you did not recieve an OTP, you may possibly have your DO NOT DISTURB activated on your network provider.',
                  style: otpstyle,
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'To enable you receive SMS/OTP please do the following:',
                  style: otpstyle,
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  '- MTN, text ALLOW to 2442.',
                  style: otpstyle,
                ),
                const SizedBox(
                  height: 5,
                ),
                Text('- GLO, text CANCEL to 2442.', style: otpstyle),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  ' - AIRTEL, text STOP to 2442.',
                  style: otpstyle,
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  '- 9MOBILE, text START to 2442',
                  style: otpstyle,
                ),
                const SizedBox(
                  height: 10,
                ),
                GestureDetector(
                    onTap: () {
                      controller.resendOtp(email);
                      print(email);
                      Get.back();
                    },
                    child: const Align(
                        alignment: Alignment.center, child: Text('Resend OTP', style: TextStyle(color: kPrimaryColor))))
              ],
            ),
          ),
        ],
      ));
}

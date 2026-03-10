// ignore_for_file: prefer_const_constructors

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

import '../../../../constants/dark_mode_helper.dart';

class VerifyPinOtp extends StatefulWidget {
  const VerifyPinOtp({
    Key? key,
    required this.securePin,
  }) : super(key: key);
  final String securePin;

  @override
  State<VerifyPinOtp> createState() => _VerifyPinOtpState();
}

class _VerifyPinOtpState extends State<VerifyPinOtp> {
  final TextEditingController _otpPinController = TextEditingController();
  final _authController = Get.find<WayaQuickAuthController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _authController.isLoading.value,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            backgroundColor: getAppColor(Colors.white),
          ),
          backgroundColor: getAppColor(Colors.white),
          body: SafeArea(
              child: Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20, bottom: 50),
            child: Column(
              children: [
                CustomSvg(
                  assetName: wayaQuickLogo,
                  height: 46,
                  width: 80,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Verify OTP',
                          style: TextStyle(
                            color: getAppColor(Colors.black),
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Text(
                        'Please input the OTP sent to your email address or phone number which will enable you to create your secure PIN',
                        style: TextStyle(
                          color: getGreyTextColor(context),
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      CustomOtpField(
                        radius: 0,
                        obscureText: true,
                        length: 6,
                        pinController: _otpPinController,
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      BtnElevated(
                          child: Text(
                            'Create PIN',
                          ),
                          onPressed: () {
                            // Get.to(() => PinCreatedSucess());
                            if (_otpPinController.text.length == 6) {
                              _authController.createPin(_otpPinController.text);
                            }
                          }),
                      const SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ),
      ),
    );
  }
}

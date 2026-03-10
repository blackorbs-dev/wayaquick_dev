// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/views/create_pin/change_pin.dart';

import '../../../../constants/dark_mode_helper.dart';

class PinResetOtpScreen extends StatefulWidget {
  const PinResetOtpScreen({
    Key? key,
    required this.emailorPhone,
  }) : super(key: key);
  final String emailorPhone;

  @override
  State<PinResetOtpScreen> createState() => _PinResetOtpScreenState();
}

class _PinResetOtpScreenState extends State<PinResetOtpScreen> {
  final TextEditingController _otpPinController = TextEditingController();
  final _authController = Get.find<WayaQuickAuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: getAppColor(Colors.white),
      ),
      backgroundColor: getAppColor(Colors.white),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20, bottom: 50),
        child: ListView(
          children: [
            CustomSvg(
              assetName: wayaQuickLogo,
              height: 46,
              width: 80,
            ),
            const SizedBox(
              height: 80,
            ),
            Align(
              alignment: Alignment.center,
              child: Text(
                'Reset your PIN',
                style: TextStyle(
                  color: getAppColor(Colors.black),
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Text(
              'Please Input the OTP sent to your email address or phone number',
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
              onComplete: () {
                // _authController.verifyOtp(
                //         otpCode: verificationOtpController.text);
              },
            ),
            const SizedBox(
              height: 40,
            ),
            BtnElevated(
                child: Text(
                  'Change PIN',
                ),
                onPressed: () {
                  if (_otpPinController.text.length == 6) {
                    Get.to(() => ChangePin(
                          emailorPhone: widget.emailorPhone,
                          otpcode: int.parse(_otpPinController.text),
                        ));
                  }
                }),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                // ));
              },
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  'Did not get OTP?',
                  style: TextStyle(color: primaryColor, fontWeight: FontWeight.w500, fontSize: 14),
                ),
              ),
            )
          ],
        ),
      )),
    );
  }
}

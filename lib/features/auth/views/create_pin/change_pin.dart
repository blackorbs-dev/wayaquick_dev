// ignore_for_file: prefer_const_constructors

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

import '../../../../constants/dark_mode_helper.dart';

class ChangePin extends StatefulWidget {
  const ChangePin({
    Key? key,
    required this.emailorPhone,
    required this.otpcode,
  }) : super(key: key);

  final String emailorPhone;
  final int otpcode;

  @override
  State<ChangePin> createState() => _ChangePinState();
}

class _ChangePinState extends State<ChangePin> {
  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _confirmPinController = TextEditingController();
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
            padding: const EdgeInsets.only(
              left: 25.0,
              right: 25,
            ),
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
                    'Create a Secure Pin',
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
                  'Keep your account safe with a 4 digit pin',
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
                Text(
                  'Input Pin',
                  style: TextStyle(
                    color: getAppColor(Colors.black),
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                SizedBox(
                  height: size4.h,
                ),
                CustomOtpField(
                  radius: 0,
                  obscureText: true,
                  length: 4,
                  pinController: _pinController,
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'Confirm New Pin',
                  style: TextStyle(
                    color: getAppColor(Colors.black),
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                SizedBox(
                  height: size4.h,
                ),
                CustomOtpField(
                  radius: 0,
                  obscureText: true,
                  length: 4,
                  pinController: _confirmPinController,
                ),
                const SizedBox(
                  height: 40,
                ),
                BtnElevated(
                    child: Text(
                      'Continue',
                    ),
                    onPressed: () {
                      if (_pinController.text.length == 4 && _pinController.text == _confirmPinController.text) {
                        _authController.securePin = _pinController.text;
                        _authController.changePin(_pinController.text, widget.emailorPhone, widget.otpcode);
                      }
                    }),
              ],
            ),
          )),
        ),
      ),
    );
  }
}

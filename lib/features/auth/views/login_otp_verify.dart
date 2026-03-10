// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

import '../../../constants/dark_mode_helper.dart';

class LoginOtpVerify extends StatefulWidget {
  const LoginOtpVerify({Key? key}) : super(key: key);
  @override
  State<LoginOtpVerify> createState() => _LoginOtpVerifyState();
}

class _LoginOtpVerifyState extends State<LoginOtpVerify> {
  final TextEditingController _otpPinController = TextEditingController();
  final _authController = Get.find<WayaQuickAuthController>();

  Color get _colorBackground => getAppColor(Colors.white);

  Color get _colorBorder => Colors.grey.withOpacity(0.3);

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
                'Verify Login',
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
            const Text(
              'Please Input the OTP sent to your email address or phone number',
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
            PinCodeTextField(
              autovalidateMode: AutovalidateMode.disabled,
              validator: (value) {
                if (value == '') {
                  return "Pin cannot be empty";
                } else if (value!.length < 6) {
                  return 'Enter your 6 digit Pin';
                } else {
                  return null;
                }
              },
              onChanged: (value) {},
              cursorColor: getAppColor(Colors.black),
              appContext: context,
              length: 6,
              controller: _otpPinController,
              backgroundColor: Colors.transparent,
              enableActiveFill: false,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              autoDisposeControllers: false,
              enablePinAutofill: true,
              autoFocus: false,
              pinTheme: PinTheme(
                errorBorderColor: Colors.red,
                borderRadius: BorderRadius.circular(8),
                borderWidth: 1,
                fieldWidth: 46,
                fieldHeight: 48,
                activeColor: _colorBorder,
                activeFillColor: _colorBackground,
                inactiveColor: _colorBorder,
                selectedColor: _colorBorder,
                inactiveFillColor: getAppColor(Colors.white),
                selectedFillColor: getAppColor(Colors.white),
                shape: PinCodeFieldShape.box,
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            Obx(
              () => NormalButtonWidget(
                  loading: _authController.isLoading.value,
                  buttonText: 'Login',
                  width: double.infinity,
                  onpressed: () {
                    if (_otpPinController.text.length == 6) {
                      _authController.login(otpCode: _otpPinController.text, context: context);
                      // _authController.login(
                      //     password: widget.password,
                      //     phoneorEmail: widget.emailorPhone,
                      //     otp: _otpPinController.text.toString());
                    }
                  }),
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                // ));
              },
              child: Align(
                alignment: Alignment.center,
                child: const Text(
                  'Did not get OTP?',
                  style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.w500, fontSize: 14),
                ),
              ),
            )
          ],
        ),
      )),
    );
  }
}

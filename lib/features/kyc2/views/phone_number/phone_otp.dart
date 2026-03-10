// ignore_for_file: prefer_const_constructors

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

import '../../../../core/Theme/app_color.dart';
import '../../../../core/helpers/assets.dart';
import '../../../../core/helpers/custom_svg.dart';
import '../../../../core/helpers/functions.dart';
import '../../../../core/widgets/custom_otp_field.dart';
import '../../../../core/widgets/elevated_btn.dart';
import '../../controller/kyc_controller.dart';

class PhoneOTPScreen extends StatefulWidget {
  const PhoneOTPScreen({
    Key? key,
    required this.emailorPhone,
  }) : super(key: key);
  final String emailorPhone;

  @override
  State<PhoneOTPScreen> createState() => _PhoneOTPScreenState();
}

class _PhoneOTPScreenState extends State<PhoneOTPScreen> {
  final TextEditingController _otpPinController = TextEditingController();
  final _authController = Get.find<WayaQuickAuthController>();

  final _kycController = Get.find<KYCController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _kycController.isLoading.value,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0.5,
            title: Text('Phone Verfication'),
            foregroundColor: Colors.white,
            backgroundColor: primaryColor,
          ),
          backgroundColor: Colors.white,
          body: SafeArea(
              child: Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20, bottom: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    SizedBox(
                      child: CustomSvg(assetName: 'verifyOtpTopImage'),
                    ),
                  ],
                ),
                SizedBox(
                  height: 20.h,
                ),
                Align(
                  alignment: Alignment.center,
                  child: const Text(
                    'Verify your Account',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  'A one time verification code has been sent to the phone number you signed up with',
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
                      'Verify',
                    ),
                    onPressed: () {
                      // Get.to(() => PhoneVerifcationSuccess());
                      if (_otpPinController.text.length == 6) {
                        // _kycController
                        //     .kycVerifyPhoneNumberOTP(_otpPinController.text);
                      }
                    }),
                const SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  onTap: () {
                    // _kycController.kycResendPhoneNumberOTP(widget.emailorPhone);
                    otpSent(context);
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Did not get OTP? Resend OTP',
                      style: TextStyle(color: primaryColor, fontWeight: FontWeight.w500, fontSize: 14),
                    ),
                  ),
                )
              ],
            ),
          )),
        ),
      ),
    );
  }

  void otpSent(context) {
    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
              content: Builder(
                builder: (context) {
                  // Get available height and width of the build area of this widget. Make a choice depending on the size.
                  var height = MediaQuery.of(context).size.height;
                  var width = MediaQuery.of(context).size.width;

                  return SizedBox(
                      height: height * 0.15,
                      width: width * 0.5,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          CustomSvg(
                            assetName: success,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'OTP has been sent succesfully',
                            style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w600),
                          )
                        ],
                      ));
                },
              ),
            ));
  }
}

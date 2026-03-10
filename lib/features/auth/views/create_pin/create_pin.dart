// ignore_for_file: prefer_const_constructors

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

import '../../../../constants/dark_mode_helper.dart';
import '../../../onboarding/views/waya_get_started.dart';

class CreateTransactionPin extends StatefulWidget {
  const CreateTransactionPin({
    Key? key,
    this.fromSetting = false,
  }) : super(key: key);
  final bool fromSetting;

  @override
  State<CreateTransactionPin> createState() => _CreateTransactionPinState();
}

class _CreateTransactionPinState extends State<CreateTransactionPin> {
  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _confirmPinController = TextEditingController();
  final _authController = Get.find<WayaQuickAuthController>();

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.dark,
          systemNavigationBarColor: getAppColor(AppColors.background),
          systemNavigationBarIconBrightness: Brightness.dark),
      child: Obx(
        () => BlurryModalProgressHUD(
          inAsyncCall: _authController.isLoading.value,
          child: Scaffold(
            appBar: widget.fromSetting
                ? AppBar(
                    automaticallyImplyLeading: true,
                    centerTitle: true,
                    title: const Text('Create Pin'),
                    foregroundColor: getAppColor(Colors.white),
                    elevation: 1,
                    backgroundColor: primaryColor,
                  )
                : AppBar(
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
                  widget.fromSetting
                      ? SizedBox(
                          height: 20,
                        )
                      : SizedBox.shrink(),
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
                      'Create a Secure PIN',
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
                    'Keep your account safe with a 4 digit PIN',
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
                    'Input PIN',
                    style: TextStyle(
                      color: getAppColor(Colors.black),
                      fontWeight: FontWeight.w500,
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
                    'Confirm New PIN',
                    style: TextStyle(
                      color: getAppColor(Colors.black),
                      fontWeight: FontWeight.w500,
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
                          _authController.createPinOtp();
                        }
                      }),
                  const SizedBox(
                    height: 20,
                  ),
                  if (!widget.fromSetting)
                    BtnElevated(
                        child: Text(
                          'Skip',
                        ),
                        onPressed: () {
                          //Get.offAll(() => BottomBar());
                          Get.offAll(() => const WayaGetStarted());
                        }),
                ],
              ),
            )),
          ),
        ),
      ),
    );
  }
}

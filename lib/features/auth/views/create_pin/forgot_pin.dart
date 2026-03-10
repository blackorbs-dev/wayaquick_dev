// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, body_might_complete_normally_nullable, prefer_typing_uninitialized_variables, avoid_init_to_null

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/views/login.dart';

import '../../../../constants/dark_mode_helper.dart';

class ForgotPin extends StatefulWidget {
  const ForgotPin({Key? key, this.fromSetting = false}) : super(key: key);
  final bool fromSetting;

  @override
  State<ForgotPin> createState() => _ForgotPinState();
}

class _ForgotPinState extends State<ForgotPin> {
  String? selectedValue;
  final TextEditingController numberOrEmail = TextEditingController();

  bool obscurePassword = false;

  final _formKey = GlobalKey<FormState>();
  final _authController = Get.find<WayaQuickAuthController>();

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _authController.isLoading.value,
        child: Scaffold(
          backgroundColor: getAppColor(Colors.white),
          appBar: widget.fromSetting
              ? AppBar(
                  automaticallyImplyLeading: true,
                  centerTitle: true,
                  title: const Text('Reset Pin'),
                  foregroundColor: getAppColor(Colors.white),
                  elevation: 1,
                  backgroundColor: primaryColor,
                )
              : AppBar(
                  elevation: 0,
                  backgroundColor: getAppColor(Colors.white),
                ),
          body: SafeArea(
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15.0,
                  ),
                  child: Column(
                    children: [
                      widget.fromSetting
                          ? SizedBox(
                              height: 20.h,
                            )
                          : SizedBox.shrink(),
                      CustomSvg(
                        assetName: wayaQuickLogo,
                        height: 46,
                        width: 80,
                      ),
                      const SizedBox(
                        height: 70,
                      ),
                      Text(
                        widget.fromSetting ? 'Forgot PIN' : 'Reset PIN',
                        style: TextStyle(
                          color: getAppColor(Colors.black),
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          'Please enter your phone number to reset your PIN',
                          style: TextStyle(
                            color: getGreyTextColor(context),
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            LabelTextFormField(
                              hintText: 'Phone Number',
                              noBorder: true,
                              controller: numberOrEmail,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter phone number';
                                }
                               
                                if (!GetUtils.isNumericOnly(value) || value.length != 11) {
                                  return 'Please enter a valid 11-digit phone number';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      BtnElevated(
                          child: Text(
                            'Reset PIN',
                          ),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              _authController.value = numberOrEmail.text;
                              _authController.forgotPin();
                            }
                          }),
                      SizedBox(
                        height: 40,
                      ),
                      if (!widget.fromSetting)
                        GestureDetector(
                          onTap: () {
                            Get.to(() => Login());
                          },
                          child: Text(
                            'Back to Login',
                            style: TextStyle(color: primaryColor, fontWeight: FontWeight.w500, fontSize: 14),
                          ),
                        ),
                      SizedBox(
                        height: 30,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

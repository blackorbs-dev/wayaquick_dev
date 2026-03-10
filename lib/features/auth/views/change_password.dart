// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, body_might_complete_normally_nullable, prefer_typing_uninitialized_variables, avoid_init_to_null

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

import '../../../constants/dark_mode_helper.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({Key? key, required this.emailorPhone, required this.otpcode}) : super(key: key);

  final String emailorPhone;
  final int otpcode;

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  String? selectedValue;
  final TextEditingController _confirmpasword = TextEditingController();

  final TextEditingController _password = TextEditingController();
  bool obscurePassword = false;

  final _formKey = GlobalKey<FormState>();
  final _authController = Get.find<WayaQuickAuthController>();

  RegExp passValid = RegExp(r"(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)");

  bool validatePassword(String pass) {
    String _password = pass.trim();
    if (passValid.hasMatch(_password)) {
      return true;
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: getAppColor(Colors.white),
      appBar: AppBar(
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
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomSvg(
                      assetName: wayaQuickLogo,
                      height: 46,
                      width: 80,
                    ),
                    const SizedBox(
                      height: 100,
                    ),
                    Text(
                      'Change Password',
                      style: TextStyle(
                        color: getAppColor(Colors.black),
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: const Text(
                        'Fill in your new password',
                        style: TextStyle(
                          color: kOnboardingColor2,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    LabelTextFormField(
                      obscureText: !obscurePassword,
                      hintText: 'Password',
                      noBorder: true,
                      controller: _password,
                      onChanged: (val) {},
                      suffixIcon: IconButton(
                        icon: Icon(obscurePassword ? Icons.visibility : Icons.visibility_off, color: kOnboardingColor2),
                        onPressed: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                      ),
                      validator: (value) {
                        if (value == '') {
                          return "Please enter password";
                        } else {
                          bool result = validatePassword(value!);
                          if (result) {
                            return null;
                          } else {
                            return "must contain Capital, small letter, Number & Special character";
                          }
                        }
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    LabelTextFormField(
                      hintText: 'Confirm Password',
                      noBorder: true,
                      controller: _confirmpasword,
                      obscureText: !obscurePassword,
                      validator: (value) {
                        if (value == '') {
                          return "Please enter your password again";
                        } else {
                          if (_password.text == _confirmpasword.text) {
                            return null;
                          } else {
                            return 'Password do not match';
                          }
                        }
                      },
                      suffixIcon: IconButton(
                        icon: Icon(obscurePassword ? Icons.visibility : Icons.visibility_off, color: kOnboardingColor2),
                        onPressed: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Obx(
                      () => NormalButtonWidget(
                          loading: _authController.isLoading.value,
                          buttonText: 'Change Password',
                          width: double.infinity,
                          onpressed: () {
                            if (_formKey.currentState!.validate()) {
                              _authController.forgotPasswordReset(_password.text, widget.emailorPhone, widget.otpcode);
                            }
                          }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

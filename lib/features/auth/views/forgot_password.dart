// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, body_might_complete_normally_nullable, prefer_typing_uninitialized_variables, avoid_init_to_null

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/functions.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/views/login.dart';
import 'package:wayaquick/features/auth/views/registration_one.dart';
import 'package:wayaquick/features/auth/views/signup_business_one.dart';

import '../../../constants/dark_mode_helper.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({Key? key}) : super(key: key);

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  String? selectedValue;
  final TextEditingController numberOrEmail = TextEditingController();
  final TextEditingController businessId = TextEditingController();

  final TextEditingController _password = TextEditingController();
  bool obscurePassword = false;
  bool onEntering = true;
  String selectedAccountType = "Corporate";

  final _formKey = GlobalKey<FormState>();
  final _authController = Get.find<WayaQuickAuthController>();

  @override
  Widget build(BuildContext context) {
    if (onEntering) {
      /*  numberOrEmail.text =
          _authController.introdata.read('lastLoginEmail') ?? ''; */
      onEntering = false;
    }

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
                      height: 70,
                    ),
                    Text(
                      'Forgot Password',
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
                      child: const Text(
                        'Please enter your phone number to reset your password associated with your wayapay account',
                        style: TextStyle(
                          color: kOnboardingColor2,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    Column(
                      children: [
                        fieldLabel('Select Account Type', true),
                        SizedBox(
                          height: 4,
                        ),
                        DropdownButtonFormField2<String>(
                          // barrierColor: Colors.green,
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.all(12),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Color.fromRGBO(130, 130, 130, 1),
                                width: 0.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Color.fromRGBO(130, 130, 130, 1),
                                width: 0.5,
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.red, width: 1),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Color.fromRGBO(130, 130, 130, 1),
                                width: 0.5,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Color.fromRGBO(130, 130, 130, 1),
                                width: 0.5,
                              ),
                            ),
                          ),
                          isExpanded: true,
                          hint: Text(
                            'Select your business type',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          /*   icon: const Icon(
                            Icons.arrow_drop_down,
                            color: Colors.black45,
                          ),
                          iconSize: 30,
                          style: TextStyle(color: getAppColor(Colors.black)),
                          buttonHeight: 50,
                          buttonPadding:
                              const EdgeInsets.only(left: 0, right: 5),
                          dropdownDecoration: BoxDecoration(
                            color: getAppColor(Colors.white),
                            borderRadius: BorderRadius.circular(10),
                          ), */
                          items: ['Corporate']
                              .map((item) => DropdownMenuItem<String>(
                                    value: item,
                                    child: Text(
                                      item,
                                      style: const TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  ))
                              .toList(),
                          validator: (value) {
                            if (selectedAccountType != '') {
                              return null;
                            } else {
                              return "field cannot be empty";
                            }
                          },
                          onChanged: (value) {
                            setState(() {
                              selectedAccountType = value.toString();
                              // bBusinessNameController.text = '';
                            });
                          },
                          onSaved: (value) {
                            setState(() {
                              selectedAccountType = value.toString();
                            });
                          },
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        LabelTextFormField(
                          hintText: 'Phone Number',
                          noBorder: true,
                          controller: numberOrEmail,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your phone number';
                            }
                            if (!GetUtils.isEmail(value) && value.length != 11) {
                              return 'Please enter a valid phone number';
                            }
                            return null;
                          },
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        selectedAccountType.toLowerCase() == 'corporate'
                            ? LabelTextFormField(
                                hintText: 'Business Id',
                                noBorder: true,
                                controller: businessId,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your business ID';
                                  }
                                  if (value.length != 12) {
                                    return 'Please enter a valid 12 digit business ID';
                                  }
                                  return null;
                                },
                              )
                            : SizedBox.shrink(),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Obx(
                      () => NormalButtonWidget(
                          loading: _authController.isLoading.value,
                          buttonText: 'Reset Password',
                          width: double.infinity,
                          onpressed: () {
                            if (_formKey.currentState!.validate()) {
                              _authController.value = numberOrEmail.text.trim();
                              _authController.businessId = businessId.text.trim();

                              _authController.otpForgotPassword(businessId.text.trim(), selectedAccountType);
                            }
                          }),
                    ),
                    SizedBox(
                      height: 40,
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => Login());
                      },
                      child: Text(
                        'Back to Sign in',
                        style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.w500, fontSize: 14),
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          Get.to(() => BusinessSignUpOne());
                        },
                        child: RichText(
                          text: TextSpan(
                            text: 'Don\'t have an account?',
                            style: TextStyle(color: kOnboardingColor2, fontSize: 15),
                            children: <TextSpan>[
                              TextSpan(
                                  text: ' Sign up now',
                                  style: TextStyle(
                                      decoration: TextDecoration.underline, color: kPrimaryColor, fontSize: 15))
                            ],
                          ),
                        ),
                      ),
                    )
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

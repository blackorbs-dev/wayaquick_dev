// ignore_for_file: prefer_const_constructors

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/inputer.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/model/bvn_check_model.dart';
import 'package:wayaquick/features/auth/model/reg_model.dart';
import 'package:wayaquick/features/auth/views/login.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';
import 'package:wayaquick/features/settings/views/privacy_policy.dart';

class BusinessSignUpOne extends StatefulWidget {
  const BusinessSignUpOne({super.key});

  @override
  State<BusinessSignUpOne> createState() => _BusinessSignUpOneState();
}

class _BusinessSignUpOneState extends State<BusinessSignUpOne> {
  final _authController = Get.find<WayaQuickAuthController>();
  final _kycController = Get.put(KYCController());

  final _businessformKey = GlobalKey<FormState>();
  String? selectedBusinessType;
  String? companytype;
  String? selectedCategory;
  String? businessPhoneNumber;

  String? selectedState;
  String? selectedBusinessCategory;
  bool checkAgreement = false;

  /// Business form data
  final bFirstNameController = TextEditingController();
  final bLastNameController = TextEditingController();

  final bBusinessNameController = TextEditingController();

  // final stateController = TextEditingController();
  // final officeAddressController = TextEditingController();
  final localAddressController = TextEditingController();
  final phoneNumberController = TextEditingController();
  @override
  void initState() {
    populateUserDetails();
    super.initState();
  }

  void populateUserDetails() {
    AuthBvnCheckData? bvnDetails = _kycController.authBvnDetails?.data;
    bFirstNameController.text = bvnDetails?.firstName ?? '';
    bLastNameController.text = bvnDetails?.lastName ?? '';
    _authController.personalEmailController.text = bvnDetails?.email ?? '';
    phoneNumberController.text = bvnDetails?.phoneNumber1 ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _authController.isLoading.value,
        child: SafeArea(
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            body: ListView(
  children: [
    Padding(
      padding: EdgeInsets.only(
        top: size25.h,
        left: size16.w,
        right: size16.w,
        bottom: size16.h,
      ),
      child: Column(

                  children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomSvg(
                        assetName: wayaQuickLogo,
                        height: 46,
                        width: 80,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Create your Business account ",
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium!
                              .copyWith(fontWeight: FontWeight.bold, color: Colors.black))
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Form(
                    key: _businessformKey,
                    child: Column(
                      children: [
                        CustomTextField(
                          showTopLabel: true,
                          topLabelText: "First Name",
                          textController: bFirstNameController,
                          validator: (value) {
                            if (value != '') {
                              return null;
                            } else {
                              return "First name cannot be empty";
                            }
                          },
                          maxLength: 50,
                          counterText: '',
                          keyboardType: TextInputType.name,
                          textCapitalization: TextCapitalization.words,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp("[a-zA-Z]")),
                          ],
                        ),
                        SizedBox(
                          height: size4.h,
                        ),
                        CustomTextField(
                          showTopLabel: true,
                          topLabelText: "Last Name",
                          textController: bLastNameController,
                          validator: (value) {
                            if (value != '') {
                              return null;
                            } else {
                              return "Last name cannot be empty";
                            }
                          },
                          maxLength: 50,
                          counterText: '',
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp("[a-zA-Z-]")),
                          ],
                          keyboardType: TextInputType.name,
                          textCapitalization: TextCapitalization.words,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        CustomTextField(
                          showTopLabel: true,
                          topLabelText: "Account Email Address",
                          textController: _authController.personalEmailController,
                          validator: (val) {
                            return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                    .hasMatch(val!)
                                ? null
                                : "Enter a valid email address";
                          },
                          keyboardType: TextInputType.emailAddress,
                        ),
                        fieldLabel("Account Phone Number ", true),
                        SizedBox(
                          height: size4.h,
                        ),
                        CustomTextField(
                          hintText: "081xxxxxxxx",
                          showTopLabel: false,
                          maxLength: 11,
                          counterText: '',
                          textController: phoneNumberController,
                          validator: (value) => value!.length == 11 ? null : "Phone number must be 11 digits",
                          keyboardType: TextInputType.phone,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        CustomTextField(
                          showTopLabel: true,
                          topLabelText: "Business Name On CAC Document",
                          textController: bBusinessNameController,
                          validator: (value) {
                            if (value != '') {
                              return null;
                            } else {
                              return "Business name cannot be empty";
                            }
                          },
                          counterText: '',
                          // keyboardType: TextInputType.number,
                          textCapitalization: TextCapitalization.words,
                          inputFormatters: [AlphabetSpaceTextInputFormatter()],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        CustomTextField(
                          showTopLabel: true,
                          topLabelText: "Referral Code [Optional]",
                          showRequiredSymbol: false,
                          textController: bReferralController,
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        CustomTextField(
                          showTopLabel: true,
                          topLabelText: "Support Code [Optional]",
                          showRequiredSymbol: false,
                          textController: supportCodeController,
                        ),
                        SizedBox(
                          height: size4.h,
                        ),
                        const Text(
                          'NOTE: Password must contain an uppercase character, a lowercase character, a number, a symbol and minimum of 8 characters',
                          textAlign: TextAlign.justify,
                          style: TextStyle(fontSize: 12),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        CustomTextField(
                          showTopLabel: true,
                          topLabelText: "Create Password",
                          isPasswordField: true,
                          textController: bPasswordController,
                          maxLength: 8,
                          onChanged: (value) {
                            setState(() {});
                          },
                          validator: (value) {
                            if (value == '') {
                              return "Please enter password";
                            } else {
                              //call function to check password
                              bool result = validatePassword(value!);
                              if (result) {
                                return null;
                              } else {
                                return 'Password must contain an uppercase character, a lowercase character, a number, a symbol and minimum of 8 characters';
                              }
                            }
                          },
                        ),
                        SizedBox(
                          height: size4.h,
                        ),
                        CustomTextField(
                          showTopLabel: true,
                          topLabelText: "Confirm Password",
                          isPasswordField: true,
                          textController: bPasswordConfirmController,
                          maxLength: 8,
                          validator: (value) {
                            if (value == '') {
                              return "Please enter your password again";
                            } else {
                              if (bPasswordController.text == bPasswordConfirmController.text) {
                                return null;
                              } else {
                                return 'Password do not match';
                              }
                            }
                          },
                          onChanged: (value) {
                            setState(() {});
                          },
                        ),
                        SizedBox(
                          height: size4.h,
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 1.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Material(
                                    color: Colors.white,
                                    child: Checkbox(
                                      activeColor: primaryColor,
                                      value: checkAgreement,
                                      // controller.agreementCheck.value,
                                      onChanged: (value) {
                                        setState(() {
                                          checkAgreement = !checkAgreement;
                                        });
                                      },
                                    ),
                                  ),
                                  Container(
                                      margin: const EdgeInsets.only(top: 8),
                                      width: 0.75.sw,
                                      child: RichText(
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.end,
                                        textDirection: TextDirection.rtl,
                                        maxLines: 4,
                                        text: TextSpan(
                                          text: agreement,
                                          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                              fontWeight: FontWeight.normal, color: getGreyTextColor(context)),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: wayabankPrivacyPolicyTextLink,
                                              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                                  fontWeight: FontWeight.normal,
                                                  decoration: TextDecoration.underline,
                                                  color: primaryColor),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () {
                                                  Get.to(() => const PrivacyPolicy(
                                                        mdfilename: 'privacy_policy.md',
                                                      ));
                                                },
                                            ),
                                          ],
                                        ),
                                        textScaler: TextScaler.linear(1),
                                      )),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: size20.h,
                        ),
                        BtnElevated(
                            child: Text(
                              nextText,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(fontWeight: FontWeight.bold, color: brandColorLight),
                            ),
                            onPressed: () {
                              
                              if (_businessformKey.currentState!.validate() && checkAgreement) {
                                RegistrationModel model = RegistrationModel(
                                  businessType: selectedCategory,
                                  firstName: bFirstNameController.text,
                                  bvn: _kycController.bvnNumberFromAuth.value,
                                  surname: bLastNameController.text,
                                  email: _authController.personalEmailController.text,
                                  orgEmail: _authController.personalEmailController.text,
                                  orgName: bBusinessNameController.text,
                                  phoneNumber: removeFirstZero(phoneNumberController.text),
                                  orgPhone: removeFirstZero(phoneNumberController.text),
                                  password: bPasswordConfirmController.text,
                                  referenceCode: bReferralController.text.removeAllWhitespace.isEmpty
                                      ? null
                                      : bReferralController.text.removeAllWhitespace,
                                  support: supportCodeController.text.removeAllWhitespace.isEmpty
                                      ? null
                                      : supportCodeController.text.removeAllWhitespace,
                                  cacAccount: selectedBusinessType == 'CAC Registered Business' ? true : false,
                                );

                                _authController.createCorporateAccount(data: model);
                              }
                            }),
                        SizedBox(
                          height: size20.h,
                        ),
                        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          RichText(
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            // textDirection: TextDirection.rtl,
                            softWrap: true,
                            maxLines: 2,
                            text: TextSpan(
                              text: existingMemberText,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(fontWeight: FontWeight.normal, color: getGreyTextColor(context)),
                              children: <TextSpan>[
                                TextSpan(
                                  text: loginText,
                                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                      fontWeight: FontWeight.normal,
                                      decoration: TextDecoration.underline,
                                      color: primaryColor),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Get.to(() => Login());
                                    },
                                ),
                              ],
                            ),
                            textScaler: TextScaler.linear(1),
                          ),
                        ]),
                        SizedBox(
                          height: size20.h,
                        ),
                      ],
                    ),
                  )
                ]),
              ),
  ],
            ),
          ),
        ),
      ),
    );
  }

  final bReferralController = TextEditingController();
  final supportCodeController = TextEditingController();
  final bPasswordController = TextEditingController();
  final bPasswordConfirmController = TextEditingController();

  final _passwordformKey = GlobalKey<FormState>();
  RegExp pass_valid = RegExp(r"(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)");
  double password_strength = 0;

  bool validatePassword(String pass) {
    String password = pass.trim();
    if (password.isEmpty) {
      setState(() {
        password_strength = 0;
      });
    } else if (password.length < 6) {
      setState(() {
        password_strength = 1 / 4;
      });
    } else if (password.length < 8) {
      setState(() {
        password_strength = 2 / 4;
      });
    } else {
      if (pass_valid.hasMatch(password)) {
        setState(() {
          password_strength = 4 / 4;
        });
        return true;
      } else {
        setState(() {
          password_strength = 3 / 4;
        });
        return false;
      }
    }
    return false;
  }

  String removeFirstZero(String value) {
    String number = value.substring(1);
    String normalizedNumber = '234$number';
    return normalizedNumber;
  }
}

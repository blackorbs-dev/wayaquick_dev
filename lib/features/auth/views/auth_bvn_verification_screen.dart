// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, body_might_complete_normally_nullable, prefer_typing_uninitialized_variables, avoid_init_to_null, use_build_context_synchronously

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/snackbar.dart';
import 'package:wayaquick/core/widgets/elevated_btn.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/views/login.dart';
import 'package:wayaquick/features/auth/views/otp_signup.dart';
import 'package:wayaquick/features/auth/views/signup_business_one.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';

class AuthBvnVerificationScreen extends StatefulWidget {
  const AuthBvnVerificationScreen({super.key, this.fromLogOut = false});
  final bool fromLogOut;

  @override
  State<AuthBvnVerificationScreen> createState() => _AuthBvnVerificationScreenState();
}

class _AuthBvnVerificationScreenState extends State<AuthBvnVerificationScreen> {
  final _kycController = Get.put(KYCController());
  final _authController = Get.find<WayaQuickAuthController>();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController bvnController = TextEditingController();
  final TextEditingController dobController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _kycController.isLoading.value,
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
          // floatingActionButton: FloatingSupport(),
          body: SafeArea(
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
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
                          height: 60,
                        ),
                        const Text(
                          'BVN Verification',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(
                          height: 60,
                        ),
                        inputWidget(),
                        SizedBox(
                          height: 20,
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            onTap: () {
                              Get.offAll(() => Login());
                            },
                            child: Text(
                              'Back to Sign in',
                              style: TextStyle(color: primaryColor, fontWeight: FontWeight.w500, fontSize: 14),
                            ),
                          ),
                        ),
                        Gap(10),
                        BtnElevated(
                            child: Text(
                              'Proceed',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .copyWith(fontWeight: FontWeight.bold, color: brandColorLight),
                            ),
                            onPressed: () async {
                              _authController.clearBvnVerificationMethods();
                              if (_formKey.currentState!.validate()) {
                                final response = await _kycController.verifyNewUserBvn(
                                  bvn: bvnController.text,
                                  dobInputted: dobController.text,
                                );
                                if (response) {
                                  String? email = _kycController.authBvnDetails?.data?.email ?? '';
                                  String? phone = _kycController.authBvnDetails?.data?.phoneNumber1 ?? '';
                                  String? phone2 = _kycController.authBvnDetails?.data?.phoneNumber2 ?? '';
                                  if ((email).isNotEmpty) {
                                    _authController.sendOtpNoAuth(emailOrPhone: email);
                                    _authController.addVerificationMethods(method: 'Email', value: email);
                                  }
                                  if ((phone).isNotEmpty) {
                                    _authController.sendOtpNoAuth(emailOrPhone: phone);
                                    _authController.addVerificationMethods(method: 'Phone Number 1', value: phone);
                                  }
                                  if ((phone2).isNotEmpty) {
                                    _authController.sendOtpNoAuth(emailOrPhone: phone2);
                                    _authController.addVerificationMethods(method: 'Phone Number 2', value: phone2);
                                  }
                                  WayaSnackBar.successSnackBar(message: 'OTP sent to your email and phone number');
                                  Get.to(() => VerifyAccountOtp(
                                        onPressed: () {
                                          _kycController.assignBvnFromAuth(bvnController.text);
                                          WayaSnackBar.successSnackBar(message: 'BVN Validated Successfully');
                                          // Get.to(() => RegistrationScreenOne());
                                          Get.to(() => BusinessSignUpOne());
                                        },
                                        verifyAccount: true,
                                        title: 'Verify your BVN',
                                        subtitle:
                                            'Kindly verify your BVN with the OTP sent to your registered phone number and email address.\nYou will receive an OTP shortly for verification',
                                      ));
                                }
                              }
                            }),
                        SizedBox(
                          height: 20,
                        ),
                        bvnInfoContainer(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget bvnInfoContainer() {
    return Container(
      width: Get.width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Why we need your BVN:",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "• To verify your identity.\n"
            "• To profile you correctly.\n"
            "• To protect you from fraudulent persons.",
            style: TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget inputWidget() {
    return Column(
      children: [
        LabelTextFormField(
          hintText: 'Enter your BVN',
          noBorder: false,
          labelText: 'BVN',
          labelstyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
          controller: bvnController,
          keyboardType: TextInputType.number,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your bvn number';
            }
            if (value.trim().length != 11) {
              return 'BVN must be 11 digits';
            }
            return null;
          },
        ),
        Gap(20),
        LabelTextFormField(
          readOnly: true,
          labelText: "Date of Birth",
          hintText: 'Enter Date',
          labelstyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
          noBorder: false,
          controller: dobController,
          validator: (value) {
            if (value == '') {
              return "Please select your date of birth";
            } else {
              return null;
            }
          },
          onTap: () async {
            final today = DateTime.now();
            DateTime? pickedDate = await showDatePicker(
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: ColorScheme.light(
                      primary: primaryColor, // header background color
                      onPrimary: Colors.black, // header text color (affects the year)
                      onSurface: Colors.black, // body text color
                    ),
                    dialogTheme: const DialogThemeData(
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(15.0)),
  ),
),

                    textButtonTheme: TextButtonThemeData(
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.red, // Button text color
                      ),
                    ),
                  ),
                  child: child!,
                );
              },
              initialEntryMode: DatePickerEntryMode.calendarOnly,
              context: context,
              initialDate: today,
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );

            if (pickedDate != null) {
              String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);

              setState(() {
                dobController.text = formattedDate; //set output date to TextField value.
              });
            } else {}
          },
        ),
      ],
    );
  }

  String? loginType;
}

// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

import '../../../core/network/base_controller.dart';
import '../../../constants/dark_mode_helper.dart';


class OtpScreen extends StatefulWidget {
  const OtpScreen({Key? key, required this.email, this.loginId, this.verifyAccount = false}) : super(key: key);
  final String email;
  final String? loginId;
  final bool verifyAccount;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> with BaseController {
  @override
  void initState() {
    resendOtp();
    if (widget.verifyAccount) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        handleError(
          'Your registration was not complete, an OTP has been sent to your phone number and email to complete this process',
        );
      });
    }

    super.initState();
  }

  final bizIdController = TextEditingController();

  void resendOtp() {
    if (widget.verifyAccount) {
      _authController.resendRegistationOtp(emailOrPhone: widget.email);
    }
  }

  final TextEditingController _otpPinController = TextEditingController();
  String? _otp;
  final _authController = Get.find<WayaQuickAuthController>();

  Color get _colorBackground => getAppColor(Colors.white);

  Color get _colorBorder => Colors.grey.withOpacity(0.3);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: getAppColor(Colors.white),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20, top: 20, bottom: 50),
        child: ListView(
          children: [
            const SizedBox(
              height: 80,
            ),
            CustomSvg(
              assetName: wayaLockSvg,
              height: 200,
              width: 200,
            ),
            const SizedBox(
              height: 20,
            ),
            Align(
              alignment: Alignment.center,
              child: Text(
                'Verify your Account',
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
              'A one time verification code has been sent to your email address',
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
            if (widget.loginId == null)
              LabelTextFormField(
                labelText: 'Login Id',
                labelstyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
                hintText: 'Enter your business Id',
                noBorder: false,
                maxLength: 12,
                controller: bizIdController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                validator: (value) {
                  if (value == '') {
                    return "Number cannot be empty";
                  } else if (value!.length != 12) {
                    return "Number must be 12 digits";
                  } else {
                    return null;
                  }
                },
                onChanged: (value) {},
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
              onChanged: (value) {
                setState(() {
                  _otp = value;
                });
              },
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
              // pinTheme: PinTheme(
              //   errorBorderColor: Colors.red,
              //   borderRadius: BorderRadius.circular(8),
              //   borderWidth: 1,
              //   fieldWidth: 46,
              //   fieldHeight: 48,
              //   activeColor: _colorBorder,
              //   activeFillColor: _colorBackground,
              //   inactiveColor: _colorBorder,
              //   selectedColor: _colorBorder,
              //   inactiveFillColor: getAppColor(Colors.white),
              //   selectedFillColor: getAppColor(Colors.white),
              //   shape: PinCodeFieldShape.box,
              // ),
            ),
            const SizedBox(
              height: 40,
            ),
            Obx(
              () => NormalButtonWidget(
                  loading: _authController.isLoading.value,
                  buttonText: 'Register',
                  width: double.infinity,
                  onpressed: () {
                    // Get.to(() => Login());

                    if (_otpPinController.text.length == 6 &&
                        (widget.loginId != null || (widget.loginId == null && bizIdController.text.isNotEmpty))) {
                      _authController.verifyOtp(
                          otpCode: _otpPinController.text,
                          phoneorEmail: widget.email,
                          biziD: widget.loginId ?? bizIdController.text);
                    }
                  }),
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              onTap: () {
                _authController.resendRegistationOtp(emailOrPhone: widget.email);
                otpSent(context);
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

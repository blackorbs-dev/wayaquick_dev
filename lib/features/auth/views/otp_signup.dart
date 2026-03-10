import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_countdown_timer/current_remaining_time.dart';
import 'package:flutter_countdown_timer/flutter_countdown_timer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/dimensions.dart';
import 'package:wayaquick/core/helpers/functions.dart';
import 'package:wayaquick/core/helpers/snackbar.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/core/widgets/custom_otp_field.dart';
import 'package:wayaquick/core/widgets/elevated_btn.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

class VerifyAccountOtp extends StatefulWidget {
  @override
  const VerifyAccountOtp(
      {super.key,
      this.title,
      this.subtitle,
      this.onPressed,
      this.fromPersonal = false,
      this.verifyAccount = false,
      this.email});
  final bool fromPersonal;
  final bool verifyAccount;
  final Function()? onPressed;
  final String? subtitle;
  final String? title;
  final String? email;

  @override
  State<VerifyAccountOtp> createState() => _VerifyAccountOtpState();
}

class _VerifyAccountOtpState extends State<VerifyAccountOtp> with BaseController {
  final verificationOtpController = TextEditingController();
  final bizIdController = TextEditingController();

  final _authController = Get.find<WayaQuickAuthController>();

  @override
  void initState() {
    // resendOtp();
    if (widget.verifyAccount) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (widget.email != null) {
          handleError(
            'Your registration was not complete, an OTP has been sent to your phone number and email to complete this process',
          );
        }
      });
    }
    if (widget.onPressed != null && _authController.availableBvnVerificationMethod.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        handleError('No verification methods attached to this BVN');
      });
    }

    super.initState();
  }

  // void resendOtp() {
  //   if (widget.verifyAccount && widget.email != null) {
  //     _authController.resendRegistationOtp(emailOrPhone: widget.email!);
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    int? endTime = DateTime.now().millisecondsSinceEpoch + 1000 * 60;
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _authController.isLoading.value,
        child: Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: SizedBox(
                width: 1.sw,
                height: 1.sh,
                child: Padding(
                  padding: EdgeInsets.only(top: size25.h, left: size16.w, right: size16.w, bottom: size16.h),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
                    SizedBox(
                      height: 50.h,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          child: CustomSvg(assetName: verifyOtpImage),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(widget.title ?? 'empty msg',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall!
                                .copyWith(fontWeight: FontWeight.bold, color: getTextColor(context)))
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Wrap(children: [
                      Text(widget.subtitle ?? 'empty msg2',
                          textAlign: TextAlign.center,
                          maxLines: 10,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(fontWeight: FontWeight.normal, color: getGreyTextColor(context))),
                    ]),
                    SizedBox(
                      height: 25.h,
                    ),
                    if (widget.title == 'Verify your BVN') getBvnVerificationDropDown(),
                    const Gap(15),
                    CustomOtpField(
                      radius: 5,
                      obscureText: true,
                      length: 6,
                      pinController: verificationOtpController,
                      // key: key,
                    ),
                    SizedBox(
                      height: size20.h,
                    ),
                    BtnElevated(
                        onPressed: () async {
                          if (_authController.selectedBvnVerification != null) {
                            if (verificationOtpController.text.length == 6) {
                              final isVerified = await _authController.verifyOtpNoAuth(
                                otpCode: verificationOtpController.text,
                              );
                              if (isVerified) {
                                widget.onPressed!();
                              }
                            } else {
                              return showFailureToast(context: context, error: 'Enter a valid OTP');
                            }
                          } else {
                            showSnackBar(content: 'Select a verification method');
                          }
                        },
                        child: Text(
                          'Verify your Account',
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .copyWith(fontWeight: FontWeight.bold, color: brandColorLight),
                        )),
                    SizedBox(
                      height: 20.h,
                    ),
                    CountdownTimer(
                      key: UniqueKey(),
                      endTime: endTime,
                      widgetBuilder: (_, CurrentRemainingTime? time) {
                        if (time == null) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (_authController.selectedBvnVerification != null) {
                                    _authController.resendOtpNoAuth();
                                    WayaSnackBar.successSnackBar(message: 'OTP Sent Successfully');
                                    setState(() {});
                                  } else {
                                    showSnackBar(content: 'Select a verification method');
                                  }
                                },
                                child: Text(
                                  'Didn\'t receive OTP? Resend',
                                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: primaryColor,
                                      ),
                                ),
                              ),
                            ],
                          );
                        }
                        return Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: RichText(
                              text: TextSpan(
                                text: 'Resend OTP in ',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.normal,
                                  fontSize: 15,
                                ),
                                children: <TextSpan>[
                                  TextSpan(
                                    text: '${time.sec}',
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const TextSpan(
                                    text: ' seconds',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.normal,
                                      fontSize: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget getBvnVerificationDropDown() {
    return Column(
      children: [
        fieldLabel('Methods', true),
        const SizedBox(
          height: 10,
        ),
        DropdownButtonFormField2(
          // barrierColor: Colors.green,
          decoration: dropdownDecoration(),
          isExpanded: true,
          hint: Text(
            'Select verification method',
            style: TextStyle(color: brandColorDark),
          ),
          // icon: const Icon(
          //   Icons.arrow_drop_down,
          //   color: Colors.black45,
          // ),
          // iconSize: 30,
          style: TextStyle(color: brandColorDark),
          // buttonHeight: 50,
          // buttonPadding: const EdgeInsets.only(left: 0, right: 5),
          // dropdownDecoration: BoxDecoration(
          //   color: Colors.white,
          //   borderRadius: BorderRadius.circular(10),
          // ),
          items: _authController.availableBvnVerificationMethod.map((item) {
            return DropdownMenuItem<String>(
              value: item.value,
              child: Text(
                item.value,
                style: const TextStyle(
                  fontSize: 14,
                ),
              ),
            );
          }).toList(),
          validator: (value) {
            if (value == null) {
              return 'This field is required';
            }
            return null;
          },
          onChanged: (value) {
            _authController.selectBvnVerificationMethod(value: value!);
          },

          onSaved: (value) {},
        ),
      ],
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
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomSvg(
                            assetName: success,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'OTP has been sent successfully',
                            style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w600),
                          )
                        ],
                      ));
                },
              ),
            ));
  }
}

InputDecoration dropdownDecoration() {
  return InputDecoration(
    isDense: true,
    contentPadding: EdgeInsets.zero,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(
        color: Color.fromRGBO(130, 130, 130, 1),
        width: 1,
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
      borderSide: const BorderSide(color: Colors.red, width: 1),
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
  );
}

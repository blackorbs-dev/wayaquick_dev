import 'package:flutter/material.dart';
import 'package:flutter_countdown_timer/current_remaining_time.dart';
import 'package:flutter_countdown_timer/flutter_countdown_timer.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/bottom_sheet.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/functions.dart';
import 'package:wayaquick/core/helpers/snackbar.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/core/widgets/custom_otp_field.dart';
import 'package:wayaquick/core/widgets/custom_text_field.dart';
import 'package:wayaquick/core/widgets/elevated_btn.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

class EmailVerificationSheetContent extends StatefulWidget {
  const EmailVerificationSheetContent({
    super.key,
  });

  @override
  State<EmailVerificationSheetContent> createState() => _EmailVerificationSheetContentState();
}

class _EmailVerificationSheetContentState extends State<EmailVerificationSheetContent> {
  final emailController = TextEditingController();

  final _authController = Get.find<WayaQuickAuthController>();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  FocusNode focusNode = FocusNode();
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNode.requestFocus();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: Get.height * .8,
      padding: const EdgeInsets.only(
        bottom: 0, // Adjust for keyboard
        left: 20,
        top: 20,
        right: 20,
      ),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20))),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50,
            height: 5,
            decoration: BoxDecoration(color: Colors.grey.withOpacity(.5), borderRadius: BorderRadius.circular(5)),
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                child: CustomSvg(assetName: verifyOtpImage),
              ),
            ],
          ),
          const Gap(20),
          Text("Verify Your Email",
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .displayMedium!
                  .copyWith(fontWeight: FontWeight.bold, color: Colors.black)),
          const Gap(20),
          const Text(
            "Enter the OTP sent to your email to verify your account. If you didn’t receive it, request a new one.",
            textAlign: TextAlign.center,
          ),
          const Gap(30),
          Form(
            key: _formKey,
            child: CustomTextField(
              textController: emailController,
              showTopLabel: true,
              topLabelText: "Email Address",
              validator: (val) {
                return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(val!)
                    ? null
                    : "Enter a valid email address";
              },
              keyboardType: TextInputType.emailAddress,
            ),
          ),
          Gap(Get.width * 0.08),
          Obx(
            () => BtnElevated(
              onPressed: () async {
                if (_formKey.currentState!.validate()) {
                  final response = await _authController.sendOtpNoAuth(emailOrPhone: emailController.text);
                  if (context.mounted && response) {
                    WayaSnackBar.successSnackBar(message: 'Otp Sent Successfully');
                    showFundBtmsheet(
                        context: context,
                        widget: EmailVerificationOtpModal(
                          email: emailController.text,
                        ));
                  }
                }
              },
              child: _authController.isLoading.value
                  ? const SizedBox(
                      height: 15,
                      width: 15,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    )
                  : const Text('Send OTP'),
            ),
          ),
          const Gap(15),
        ],
      ),
    );
  }
}

class EmailVerificationOtpModal extends StatefulWidget {
  final String email;
  const EmailVerificationOtpModal({super.key, required this.email});

  @override
  State<EmailVerificationOtpModal> createState() => _EmailVerificationOtpModalState();
}

class _EmailVerificationOtpModalState extends State<EmailVerificationOtpModal> with BaseController {
  final emailOtpController = TextEditingController();
  final _authController = Get.find<WayaQuickAuthController>();
  FocusNode focusNode = FocusNode();
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNode.requestFocus();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    int? endTime = DateTime.now().millisecondsSinceEpoch + 1000 * 60;
    return Container(
      padding: const EdgeInsets.all(20),
      height: Get.height * 0.7,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 5,
            decoration: BoxDecoration(color: Colors.grey.withOpacity(.5), borderRadius: BorderRadius.circular(5)),
          ),
          const Gap(20),
          Text('Verify Your Email',
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall!
                  .copyWith(fontWeight: FontWeight.bold, color: getTextColor(context))),
          const Gap(20),
          Text('Input the OTP sent to the email.',
              textAlign: TextAlign.center,
              maxLines: 10,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge!
                  .copyWith(fontWeight: FontWeight.normal, color: getGreyTextColor(context))),
          const Gap(20),
          CustomOtpField(
            radius: 5,
            obscureText: true,
            // focusNode: focusNode,
            length: 6,
            pinController: emailOtpController,
            // key: key,
          ),
          const Gap(25),
          Obx(
            () => BtnElevated(
                child: _authController.isLoading.value
                    ? const SizedBox(
                        height: 15,
                        width: 15,
                        child: CircularProgressIndicator(
                          value: 0.5,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Verify Email'),
                onPressed: () async {
                  if (emailOtpController.text.length == 6) {
                    final isVerified =
                        await _authController.verifyOtpNoAuth(otpCode: emailOtpController.text, email: widget.email);
                    if (isVerified) {
                      WayaSnackBar.successSnackBar(message: 'Email Verified successfully');
                      _authController.personalEmailController.text = widget.email;

                      Future.delayed(const Duration(seconds: 1), () {
                        if (context.mounted) {
                          Navigator.of(context)
                            ..pop()
                            ..pop();
                        }
                      });
                    }
                  } else {
                    showSnackBar(content: 'Input a valid OTP');
                  }
                }),
          ),
          const Gap(20),
          CountdownTimer(
            key: UniqueKey(),
            endTime: endTime,
            widgetBuilder: (_, CurrentRemainingTime? time) {
              if (time == null) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Didn\'t receive the OTP? Resend',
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
                          style: TextStyle(
                            color: primaryColor,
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
        ],
      ),
    );
  }
}

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshchat_sdk/freshchat_sdk.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/views/create_pin/forgot_pin.dart';
import 'package:wayaquick/features/auth/views/login.dart';

import '../../../core/widgets/bottow_navbar.dart';
import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class LoginSessionTimeout extends StatefulWidget {
  const LoginSessionTimeout({
    Key? key,
  }) : super(key: key);

  @override
  State<LoginSessionTimeout> createState() => _LoginSessionTimeoutState();
}

class _LoginSessionTimeoutState extends State<LoginSessionTimeout> {
  bool showFingerPrint = false;
  final LocalAuthentication auth = LocalAuthentication();
  final TextEditingController _otpPinController = TextEditingController();
  final _authController = Get.find<WayaQuickAuthController>();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    checkFingerprint();
  }

  Future<void> checkFingerprint() async {
    if (await auth.canCheckBiometrics) {
      final List<BiometricType> availableBiometrics = await auth.getAvailableBiometrics();
      if (availableBiometrics.isNotEmpty) {
        setState(() {
          showFingerPrint = true;
        });
        logInWithBiometrics();
      }
    }
  }

  Future<void> logInWithBiometrics() async {
    try {
      final bool didAuthenticate = await auth.authenticate(localizedReason: 'Please authenticate to login');
      if (didAuthenticate) {
        Get.offAll(() => const BottomBar());
      }
    } on PlatformException {
      // ...
    }
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: getAppBrightness(),
          statusBarBrightness: getAppBrightness(),
          systemNavigationBarColor: getAppColor(Colors.white),
          systemNavigationBarIconBrightness: getAppBrightness()),
      child: Obx(
        () => BlurryModalProgressHUD(
          inAsyncCall: _authController.isLoading.value,
          child: Scaffold(
            backgroundColor: getAppColor(Colors.white),
            body: Padding(
              padding: const EdgeInsets.all(25),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Flexible(
                            child: ListView(
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      height: Get.height * 0.1,
                                    ),
                                    const Align(
                                      alignment: Alignment.center,
                                      child: CustomSvg(
                                        assetName: wayaQuickLogo,
                                        height: 46,
                                        width: 80,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 30,
                                    ),
                                    Align(
                                      alignment: Alignment.center,
                                      child: Text(
                                        'Enter your Secure PIN',
                                        style: TextStyle(
                                          color: getAppColor(Colors.black),
                                          fontSize: 24,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 40,
                                    ),
                                    Text(
                                      'Please enter your 4 digit secure pin to login again ',
                                      style: TextStyle(
                                        color: getGreyTextColor(context),
                                        fontWeight: FontWeight.w400,
                                        fontSize: 16,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(
                                      height: 60,
                                    ),
                                    CustomOtpField(
                                      radius: 0,
                                      obscureText: true,
                                      length: 4,
                                      pinController: _otpPinController,
                                    ),
                                    const SizedBox(
                                      height: 40,
                                    ),
                                    BtnElevated(
                                        child: const Text(
                                          'Login',
                                        ),
                                        onPressed: () {
                                          if (_otpPinController.text.length == 4) {
                                            _authController
                                                .validatePinSessionTimeout(int.parse(_otpPinController.text));
                                          }
                                        }),
                                    const SizedBox(
                                      height: 20,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Get.to(() => const ForgotPin());
                                      },
                                      child: Text(
                                        'Forgot PIN?',
                                        style:
                                            TextStyle(color: primaryColor, fontWeight: FontWeight.w500, fontSize: 14),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 20,
                                    ),
                                    Center(
                                      child: TextButton(
                                        onPressed: () {
                                          Get.offAll(() => const Login());
                                        },
                                        child: RichText(
                                          text: TextSpan(
                                            text: 'Login back with password?',
                                            style: TextStyle(color: primaryColor, fontSize: 15),
                                            children: <TextSpan>[
                                              TextSpan(
                                                  text: 'Login',
                                                  style: TextStyle(
                                                      decoration: TextDecoration.underline,
                                                      color: primaryColor,
                                                      fontSize: 15))
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 20,
                                    ),
                                    if (showFingerPrint)
                                      IconButton(
                                          onPressed: () async {
                                            logInWithBiometrics();
                                          },
                                          iconSize: Get.height * 0.08,
                                          icon: Icon(
                                            Icons.fingerprint,
                                            color: primaryColor,
                                            size: Get.height * 0.08,
                                          )),
                                    if (showFingerPrint)
                                      const SizedBox(
                                        height: 20,
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            floatingActionButton: Hero(
              tag: 'support',
              child: Material(
                color: Colors.transparent,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(180),
                    color: kPrimaryColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: const Offset(0, 3), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 8, right: 10, left: 10),
                    child: InkWell(
                      onTap: () {
                        Get.bottomSheet(
                            SupportBottomSheet(
                              onFirstTap: () {
                                Freshchat.showConversations();
                              },
                              onSecondTap: () async {
                                var phone = "tel:+23413300359";
                                Uri uri = Uri.parse(phone);
                                if (await canLaunchUrl(uri)) {
                                  launchUrl(uri);
                                }
                              },
                              onThirdTap: () {
                                const url = "https://wayalinks.freshdesk.com/support/home";
                                var encoded = Uri.encodeFull(url);
                                _authController.launchURL(encoded);
                              },
                            ),
                            isScrollControlled: true);
                        //
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.contact_support_rounded, size: 20, color: getAppColor(Colors.white)),
                          const SizedBox(width: 4),
                          Text(
                            'Support',
                            style: TextStyle(
                              color: getAppColor(Colors.white),
                              fontWeight: FontWeight.normal,
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

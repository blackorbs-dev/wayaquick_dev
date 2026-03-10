import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/outline_button.dart';
import 'package:wayaquick/core/widgets/round_button.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/views/login.dart';
import 'package:wayaquick/features/auth/views/signup_business_one.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({Key? key, this.anotherApp = false, this.token, this.currentAppName = 'wayaquick'})
      : super(key: key);

  final bool anotherApp;
  final String? token;
  final String currentAppName;

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  final introdata = GetStorage();

  final _authController = Get.put<WayaQuickAuthController>(WayaQuickAuthController(), permanent: true);

  @override
  void initState() {
    introdata.write("seenOnboarding", true);
    if (widget.anotherApp) {
      _authController.pubspecPackageName = widget.currentAppName;
      if (widget.token != null) {
        introdata.write('token', widget.token);
      }
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const CustomSvg(
                assetName: wayaQuickLogo,
                height: 46,
                width: 80,
              ),
              const CustomSvg(
                assetName: wayaOnboard8Svg,
                height: 300,
                width: 300,
              ),
              const Text(
                'Discover, Connect and Transact with Wayaquick application',
                style: TextStyle(
                  color: kOnboardingColor2,
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              Column(
                children: [
                  RoundedButtonWidget(
                      buttonText: 'Get Started',
                      width: double.infinity,
                      onpressed: () {
                        Get.to(() => const BusinessSignUpOne());
                      }),
                  const SizedBox(
                    height: 15,
                  ),
                  OutlineButtonWidget(
                      buttonText: 'Login',
                      width: double.infinity,
                      onpressed: () {
                        Get.to(() => const Login());
                      }),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

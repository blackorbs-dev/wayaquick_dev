import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/dimensions.dart';
import 'package:wayaquick/core/helpers/functions.dart';
import 'package:wayaquick/core/widgets/elevated_btn.dart';
import 'package:wayaquick/features/auth/views/login.dart';

class RegistrationSucess extends StatelessWidget {
  @override
  RegistrationSucess({super.key});

  final verificationOtpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: 1.sw,
          height: 1.sh,
          child: Padding(
            padding: EdgeInsets.only(
              left: size16.w,
              right: size16.w,
            ),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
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
                      Text('Registration Successful',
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
                    Text('Login with your registered phone/email and password',
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .copyWith(fontWeight: FontWeight.normal, color: getGreyTextColor(context))),
                  ]),
                  SizedBox(
                    height: 25.h,
                  ),
                  SizedBox(
                    height: size20.h,
                  ),
                  BtnElevated(
                      child: Text(
                        'Login',
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .copyWith(fontWeight: FontWeight.bold, color: brandColorLight),
                      ),
                      onPressed: () {
                        Get.offAll(() => const Login());
                      }),
                ]),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';

import '../../../../constants/dark_mode_helper.dart';
import '../../../onboarding/views/waya_get_started.dart';

class PinCreatedSucess extends StatelessWidget {
  @override
  PinCreatedSucess({Key? key}) : super(key: key);

  final verificationOtpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.dark,
          systemNavigationBarColor: getAppColor(AppColors.background),
          systemNavigationBarIconBrightness: Brightness.dark),
      child: Scaffold(
        body: SafeArea(
          child: SizedBox(
            width: 1.sw,
            height: 1.sh,
            child: Padding(
              padding: EdgeInsets.only(
                left: size16.w,
                right: size16.w,
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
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
                      Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Secure PIN Created Successfully',
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall!
                                    .copyWith(fontSize: 17, fontWeight: FontWeight.bold, color: getTextColor(context)))
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Wrap(children: [
                        Text('This PIN can now be used whenever you want to perform a transaction',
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
                            'Continue',
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                .copyWith(fontWeight: FontWeight.bold, color: brandColorLight),
                          ),
                          onPressed: () {
                            Get.offAll(() => const WayaGetStarted());
                          }),
                    ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
// import 'package:wayaquick/core/theme/app_color.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/widgets/bottow_navbar.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';
// import 'package:wayaquick/app/wayabank/core_config/components/bottom_navbar.dart';
// import 'package:wayaquick/app/wayabank/core_config/helpers/all_config.dart';
// import 'package:wayaquick/app/wayabank/features/auth/views/login/login.dart';
// import 'package:wayaquick/app/wayabank/features/kyc/controller/kyc_controller.dart';

class BVNVerificationSuccess extends StatefulWidget {
  @override
  const BVNVerificationSuccess({Key? key}) : super(key: key);

  @override
  State<BVNVerificationSuccess> createState() => _BVNVerificationSuccessState();
}

class _BVNVerificationSuccessState extends State<BVNVerificationSuccess> {
  final verificationOtpController = TextEditingController();
  final _kycController = Get.find<KYCController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Success'),
        foregroundColor: Colors.white,
        elevation: 1,
        backgroundColor: primaryColor,
      ),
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
                      Text('Successful',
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
                    Text('Business Information updated successful',
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .copyWith(fontSize: 16, fontWeight: FontWeight.normal, color: getGreyTextColor(context))),
                  ]),
                  SizedBox(
                    height: 25.h,
                  ),
                  SizedBox(
                    height: size20.h,
                  ),
                  BtnElevated(
                      child: Text(
                        'Back to home',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        Get.offAll(() => const BottomBar());
                      }),
                ]),
          ),
        ),
      ),
    );
  }
}

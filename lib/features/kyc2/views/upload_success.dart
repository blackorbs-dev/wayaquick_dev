import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/dimensions.dart';
import 'package:wayaquick/core/helpers/functions.dart';
import 'package:wayaquick/core/widgets/bottow_navbar.dart';
import 'package:wayaquick/core/widgets/elevated_btn.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';

class UploadSuccess extends StatefulWidget {
  @override
  const UploadSuccess({Key? key, this.message}) : super(key: key);
  final String? message;

  @override
  State<UploadSuccess> createState() => _UploadSuccessState();
}

class _UploadSuccessState extends State<UploadSuccess> {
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
        automaticallyImplyLeading: false,
        backgroundColor: primaryColor,
        title: const Text('Success'),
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
                    Text(widget.message ?? 'Document uploaded successfully ',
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
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .copyWith(fontWeight: FontWeight.bold, color: brandColorLight),
                      ),
                      onPressed: () {
                        _kycController.isBVNValid.value = true;
                        Get.offAll(() => const BottomBar());
                      }),
                ]),
          ),
        ),
      ),
    );
  }
}

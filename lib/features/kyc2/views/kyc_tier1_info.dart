import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/features/kyc2/views/phone_number/phone_otp.dart';

import '../../../core/Theme/app_color.dart';
import '../../../core/helpers/functions.dart';
import '../controller/kyc_controller.dart';
import 'email/email_otp.dart';

class KycTier1Info extends StatefulWidget {
  const KycTier1Info(
      {super.key,
      required this.isVerified,
      required this.dailyCount,
      required this.dailyLimit,
      required this.singleLimit});

  final bool isVerified;
  final String dailyCount;
  final String dailyLimit;
  final String singleLimit;

  @override
  State<KycTier1Info> createState() => _KycTier1InfoState();
}

class _KycTier1InfoState extends State<KycTier1Info> {
  final _kycontroller = Get.find<KYCController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _kycontroller.isBvnLoading.value,
        child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: const Text('Upgrade KYC Level'),
              foregroundColor: Colors.white,
              elevation: 1,
              backgroundColor: primaryColor,
            ),
            body: Column(
              children: [
                _manageTile(
                    title: 'Email Verification',
                    subtitle: _kycontroller.emailVerificationStatus,
                    onpressed: () {
                      Get.to(() => const EmailOTPScreen());
                    },
                    isVerified: _kycontroller.emailVerificationStatus == 'APPROVED'),
                _manageTile(
                    title: 'Phone Verification',
                    subtitle: _kycontroller.phoneVerificationStatus,
                    onpressed: () {
                      Get.to(() => const PhoneOTPScreen(
                            emailorPhone: '',
                          ));
                    },
                    isVerified: _kycontroller.phoneVerificationStatus == 'APPROVED'),
                const Text('Status:'),
                const SizedBox(
                  height: 5,
                ),
                Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: widget.isVerified ? Colors.green : Colors.red),
                  height: 30.h,
                  width: 150.w,
                  child: Text(
                    widget.isVerified ? 'Completed' : 'Not Completed',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // ignore: prefer_const_literals_to_create_immutables
                        children: [
                          const Text(
                            'You are limited to',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Text(
                              'Daily transaction limit count  - ${widget.dailyCount} ',
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Text(
                              'Daily transaction limit - NGN ${formatCurrency(widget.dailyLimit)}',
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: Text(
                              'Single Transaction Limit - NGN ${formatCurrency(widget.singleLimit)} ',
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                            ),
                          ),
                        ]),
                  ),
                )
              ],
            )),
      ),
    );
  }
}

Widget _manageTile(
    {required String title, required String subtitle, bool isVerified = false, required Function onpressed}) {
  return GestureDetector(
    onTap: () {
      if (!isVerified) {
        onpressed();
      }
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Card(
        color: Colors.white,
        child: ListTile(
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Text(
              subtitle,
              style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: Colors.black),
            ),
          ),
          trailing: isVerified
              ? const Icon(
                  Icons.check_circle_outline,
                  color: Colors.green,
                )
              : const Icon(Icons.arrow_forward_ios),
        ),
      ),
    ),
  );
}

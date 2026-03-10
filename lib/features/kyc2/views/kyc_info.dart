import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/functions.dart';

import '../../auth/controller/auth_controller.dart';
import '../controller/kyc_controller.dart';

class KycInfo extends StatefulWidget {
  const KycInfo({
    super.key,
    required this.tier,
    required this.name,
    required this.isVerified,
    required this.onpressed,
    required this.dailyCount,
    required this.dailyLimit,
    required this.singleLimit,
  });

  final String tier;
  final String name;
  final bool isVerified;

  final Function onpressed;
  final String dailyCount;
  final String dailyLimit;
  final String singleLimit;
  @override
  State<KycInfo> createState() => _KycInfoState();
}

class _KycInfoState extends State<KycInfo> {
  final _authController = Get.find<WayaQuickAuthController>();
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
                    title: 'Tier ${widget.tier}',
                    subtitle: widget.name,
                    onpressed: () {
                      widget.onpressed();
                    },
                    isVerified: widget.isVerified),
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
}

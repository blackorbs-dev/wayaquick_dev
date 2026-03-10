import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/transaction/views/transaction.dart';
import 'package:wayaquick/features/transaction/views/withdrawal_history.dart';

import '../../../core/Theme/app_color.dart';
import '../../../constants/dark_mode_helper.dart';

class TransactionLanding extends StatefulWidget {
  const TransactionLanding({super.key});

  @override
  State<TransactionLanding> createState() => _TransactionLandingState();
}

class _TransactionLandingState extends State<TransactionLanding> {
  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Transaction'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.only(left: Get.width * 0.025, right: Get.width * 0.025),
            child: Container(
              width: double.infinity,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: getAppColor(Colors.grey).withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 3), // changes position of shadow
                  ),
                ],
                border: Border.all(color: getAppColor(AppColors.background), width: 1),
                color: getAppColor(AppColors.background),
              ),
              child: listItem(grossRevenueSvg, 'WayaQuick Transactions', () {
                Get.to(() => const Transactions());
              }),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Padding(
            padding: EdgeInsets.only(left: Get.width * 0.025, right: Get.width * 0.025),
            child: Container(
              width: double.infinity,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: getAppColor(Colors.grey).withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 3), // changes position of shadow
                  ),
                ],
                border: Border.all(color: getAppColor(AppColors.background), width: 1),
                color: getAppColor(AppColors.background),
              ),
              child: listItem(grossRevenueSvg, 'Withdrawal History', () {
                Get.to(() => const WithdrawalHistory());
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget listItem(String icon, String title, Function() onpressed) {
    return GestureDetector(
      onTap: onpressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Row(
          children: [
            const CustomSvg(
              assetName: grossRevenueSvg,
            ),
            const SizedBox(
              width: 15,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.grayColor,
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/views/create_pin/create_pin.dart';
import 'package:wayaquick/features/auth/views/create_pin/forgot_pin.dart';
import 'package:wayaquick/features/auth/views/forgot_password.dart';
import 'package:wayaquick/features/auth/views/manage_2fa.dart';

import '../../../core/Theme/app_color.dart';
import '../../../constants/dark_mode_helper.dart';

class Security extends StatefulWidget {
  const Security({Key? key}) : super(key: key);

  @override
  State<Security> createState() => _SecurityState();
}

class _SecurityState extends State<Security> {
  final TextEditingController _otpPinController = TextEditingController();

  bool enableBiometric = false;
  bool enableTwoFactor = false;
  String? emailorPhone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Security'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
      ),
      backgroundColor: getAppColor(Colors.white),
      body: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Container(
            width: double.infinity,
            height: 70,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: getAppColor(Colors.white)),
            child: securityItems(changePassSvg, 'Change Password', arrowSvg, () {
              Get.to(() => const ForgotPassword());
            }),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            width: double.infinity,
            height: 70,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: getAppColor(Colors.white)),
            child: securityItems(changePassSvg, 'Create a secure PIN', arrowSvg, () {
              Get.to(() => const CreateTransactionPin(
                    fromSetting: true,
                  ));
            }),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            width: double.infinity,
            height: 70,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: getAppColor(Colors.white)),
            child: securityItems(changePassSvg, 'Reset PIN', arrowSvg, () {
              Get.to(() => const ForgotPin(
                    fromSetting: true,
                  ));
            }),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            width: double.infinity,
            height: 70,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: getAppColor(Colors.white)),
            child: securityItems(twofactorSvg, 'Manage 2FA', arrowSvg, () {
              Get.to(() => const Manage2FA());
            }),
          ),
        ],
      ),
    );
  }

  Widget securityItems(String image, String title, String icon, Function() onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Card(
        color: getAppColor(Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomSvg(assetName: image),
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
                Icons.arrow_forward_ios,
                color: AppColors.grayColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget securityItem(String image, String title, bool switchboolValue, Function() onPressed) {
    // var switchboolValue;
    return GestureDetector(
      onTap: onPressed,
      child: Card(
        color: getAppColor(Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomSvg(assetName: image),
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
              Switch(
                  activeColor: getAppColor(AppColors.primary),
                  value: switchboolValue,
                  onChanged: (value) {
                    setState(() {
                      switchboolValue = !switchboolValue;
                    });
                  })
            ],
          ),
        ),
      ),
    );
  }
}

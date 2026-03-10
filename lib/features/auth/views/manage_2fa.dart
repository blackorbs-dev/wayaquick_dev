import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

import '../../../constants/dark_mode_helper.dart';

class Manage2FA extends StatefulWidget {
  const Manage2FA({super.key});

  @override
  State<Manage2FA> createState() => _Manage2FAState();
}

class _Manage2FAState extends State<Manage2FA> {
  final authController = Get.find<WayaQuickAuthController>();

  @override
  void initState() {
    authController.get2FAStatus();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: authController.isLoading.value,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: true,
            centerTitle: true,
            title: const Text('Manage 2FA'),
            foregroundColor: getAppColor(Colors.white),
            elevation: 1,
            backgroundColor: primaryColor,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Card(
                    child: ListTile(
                      title: const Text(
                        'Two Factor Authenticator(2FA)',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                      subtitle: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.0),
                        child: Text(
                          'Enable or disable 2FA',
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      trailing: Obx(
                        () => Switch(
                          value: authController.twoFAStatus.value,
                          onChanged: (value) {
                            authController.toggle2FA();
                          },
                          activeColor: primaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _manageTile(
      {required String title, required String subtitle, required bool val, required Function onpressed}) {
    return GestureDetector(
      onTap: () {
        onpressed();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5.0),
        child: Card(
          child: ListTile(
            title: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Text(
                subtitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ),
            trailing: Switch(
              value: val,
              onChanged: (value) {
                setState(() {
                  val = !val;
                });
              },
              activeColor: primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}

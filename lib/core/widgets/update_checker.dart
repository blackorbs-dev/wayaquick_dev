import 'package:app_version_update/app_version_update.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

import '../../constants/dark_mode_helper.dart';

class UpdateChecker {
  static final WayaQuickAuthController _authController =
      Get.put<WayaQuickAuthController>(WayaQuickAuthController(), permanent: true);

  static void checkForUpdate(BuildContext context) async {
    const appleId = '1234567890'; // If this value is null, its packagename will be considered
    const playStoreId = 'ng.wayaquick'; // If this value is null, its packagename will be considered
    const country = 'ng'; // If this value is null 'us' will be the default value
    await AppVersionUpdate.checkForUpdates(appleId: appleId, playStoreId: playStoreId, country: country)
        .then((data) async {
      if (data.canUpdate!) {
        showDialog(
            context: context,
            builder: (context) {
              return StatefulBuilder(builder: (context, setState) {
                return SimpleDialog(
                  backgroundColor: Colors.transparent,
                  children: [
                    Container(
                      decoration:
                          BoxDecoration(color: getAppColor(Colors.white), borderRadius: BorderRadius.circular(25)),
                      child: Column(
                        children: [
                          Image.asset('assets/update_image.png',
                              package: _authController.pubspecPackageName == 'wayaquick' ? null : 'wayaquick',
                              fit: BoxFit.contain),
                          const SizedBox(
                            height: 16,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Column(
                              children: [
                                const Row(),
                                Text(
                                  'New Update Available!',
                                  style: TextStyle(fontSize: 15.5.sp, fontWeight: FontWeight.w700),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                Text(
                                  'WayaQuick has been upgraded with new features, kindly click the button below to update your app and start enjoy the new features.',
                                  style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    launchUrl(Uri.parse('https://play.google.com/store/apps/details?id=ng.wayaquick'));
                                  },
                                  child: Container(
                                    height: 40,
                                    width: 166,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(40),
                                        gradient: const LinearGradient(colors: [Color(0xffFF6634), Color(0xffE7472C)])),
                                    child: Center(
                                      child: Text(
                                        'UPDATE NOW!',
                                        style: TextStyle(
                                            fontSize: 12.sp,
                                            color: getAppColor(Colors.white),
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              });
            });
      }
    });
  }
}

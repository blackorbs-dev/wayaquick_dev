import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// import 'package:wayaquick/app/wayabank/features/onbaording/get_started.dart';
// import 'package:wayagram/app/bindings/wayagram_binding.dart';
// import 'package:wayagram/app/modules/multiplexor/multiplexor.dart';
import 'package:wayaquick/core/widgets/dashboard_item.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

import '../../../constants/colors.dart';
// import 'package:wayapos/features/onboarding/views/get_started_screen.dart'
//     as wayapos;

import '../../../constants/dark_mode_helper.dart';

class OtherWayaBusinesses extends StatelessWidget {
  const OtherWayaBusinesses({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _authController = Get.find<WayaQuickAuthController>();
    final introdata = GetStorage();
    String token = introdata.read('token');
    return Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: getAppColor(const Color.fromRGBO(242, 242, 242, 1)),
            borderRadius: const BorderRadius.all(Radius.circular(15))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'What more can your app do',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 20,
                    color: getAppColor(Colors.black),
                  ),
            ),
            Container(
              width: 30,
              color: kPrimaryColor,
              height: 3,
            ),
            const SizedBox(
              height: 10,
            ),
            Row(children: <Widget>[
              DashboardItem(
                //useSubtitle: false,
                icon: 'wayagram',
                text: 'Wayagram',
                onTap: () {
                  openAppOrAppStorePlayStore("ng.wayabank", "https://play.google.com/store/apps/details?id=ng.wayagram",
                      "https://apps.apple.com/us/app/wayagram/id6444311693");
                  // Get.to(
                  //     () => Multiplexor(
                  //         anotherApp: true,
                  //         currentApp: _authController.pubspecPackageName!,
                  //         token: ''),
                  //     binding: WayagramBinding());
                },
                textStyle:
                    Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 8, color: getAppColor(Colors.black)),

                subtitleStyle:
                    Theme.of(context).textTheme.bodyMedium?.copyWith(color: getAppColor(Colors.black), fontSize: 8),
                subtitle: 'Connect with friends, clients and customer',
              ),
              DashboardItem(
                subtitle: 'Free internet banking and bills payment',
                icon: 'wayabank',
                text: 'Wayabank',
                onTap: () {
                  openAppOrAppStorePlayStore("ng.wayabank", "https://play.google.com/store/apps/details?id=ng.wayabank",
                      "https://apps.apple.com/us/app/wayabank/id1658552439");
                  // Get.to(GetStartedView(
                  //     anotherApp: true,
                  //     currentAppName: _authController.pubspecPackageName!,
                  //     token: token));
                },
                textStyle:
                    Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 8, color: getAppColor(Colors.black)),
                subtitleStyle:
                    Theme.of(context).textTheme.bodyMedium?.copyWith(color: getAppColor(Colors.black), fontSize: 8),
              ),
              DashboardItem(
                subtitle: 'Start accepting instant payment with Wayapos Terminal Device',
                icon: 'wayapos',
                text: 'Wayapos',
                onTap: () {
                  openAppOrAppStorePlayStore(
                      "ng.wayapos",
                      "https://play.google.com/store/apps/details?id=ng.wayapos&pli=1",
                      "https://apps.apple.com/us/app/wayapos/id1658554439");
                  // Get.to(wayapos.GetStartedScreen(
                  //     anotherApp: true,
                  //     currentAppName: _authController.pubspecPackageName!,
                  //     token: token));
                },
                textStyle:
                    Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 8, color: getAppColor(Colors.black)),
                subtitleStyle:
                    Theme.of(context).textTheme.bodyMedium?.copyWith(color: getAppColor(Colors.black), fontSize: 8),
              ),
            ]),
          ],
        ));
  }
}

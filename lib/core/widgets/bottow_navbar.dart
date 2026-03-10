import 'package:flutter/material.dart';
import 'package:freshchat_sdk/freshchat_sdk.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/homepage/views/homepage.dart';
import 'package:wayaquick/features/notifications/views/notification_screen.dart';
import 'package:wayaquick/features/settings/views/settings.dart';
import 'package:wayaquick/features/transaction/views/transaction_landing.dart';

// import 'package:flutter_custom_tabs/flutter_custom_tabs.dart' as customtab;

import '../../constants/app_colors.dart';
import '../../constants/dark_mode_helper.dart';
import '../../features/auth/views/login.dart';
import '../../features/settings/views/support.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({Key? key}) : super(key: key);

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  final introdata = GetStorage();
  int pageIndex = 0;

  List<Widget> pages = const [HomePage(), TransactionLanding(), NotificationScreen(), Settings()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[pageIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        currentIndex: pageIndex,
        onTap: (val) {
          setState(() {
            pageIndex = val;
          });
        },
        selectedItemColor: kPrimaryColor,
        unselectedItemColor: getAppColor(Colors.black),
        backgroundColor: getAppColor(AppColors.background),
        iconSize: 28,
        items: [
          BottomNavigationBarItem(
            label: 'Home',
            icon: Container(
              width: 42,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    width: 3,
                    color: pageIndex == 0 ? kPrimaryColor : getAppColor(Colors.white),
                  ),
                ),
              ),
              child: const Icon(
                Icons.home_outlined,
              ),
            ),
          ),
          BottomNavigationBarItem(
            label: 'Transaction',
            icon: Container(
              width: 42,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    width: 3,
                    color: pageIndex == 1 ? kPrimaryColor : getAppColor(Colors.white),
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 5.0),
                child: CustomSvg(
                  assetName: 'assets/images/transaction.svg',
                  height: 20,
                  width: 20,
                  color: pageIndex == 1 ? kPrimaryColor : getAppColor(Colors.black),
                ),
              ),
            ),
          ),
          BottomNavigationBarItem(
            label: 'Notification',
            icon: Container(
              width: 42,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    width: 3,
                    color: pageIndex == 2 ? kPrimaryColor : getAppColor(Colors.white),
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 5.0),
                child: CustomSvg(
                  assetName: 'assets/images/notification.svg',
                  height: 20,
                  width: 20,
                  color: pageIndex == 2 ? kPrimaryColor : getAppColor(Colors.black),
                ),
              ),
            ),
          ),
          BottomNavigationBarItem(
            label: 'Settings',
            icon: Container(
              width: 42,
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    width: 3,
                    color: pageIndex == 3 ? kPrimaryColor : getAppColor(Colors.white),
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 5.0),
                child: CustomSvg(
                  assetName: 'assets/images/settings.svg',
                  height: 20,
                  width: 20,
                  color: pageIndex == 3 ? kPrimaryColor : getAppColor(Colors.black),
                ),
              ),
            ),
          ),
        ],
      ),
      //backgroundColor: getAppColor(Colors.white),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Hero(
        tag: 'support',
        child: Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(180),
              color: kPrimaryColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8, right: 10, left: 10),
              child: InkWell(
                onTap: () {
                  Get.bottomSheet(
                      SupportBottomSheet(
                        onFirstTap: () {
                          String? id = introdata.read('userId');
                          if (id != null) {
                            Freshchat.identifyUser(externalId: id);
                          }
                          Freshchat.showConversations();
                        },
                        onSecondTap: () async {
                          var phone = "tel:+23413300359";
                          Uri uri = Uri.parse(phone);
                          if (await canLaunchUrl(uri)) {
                            launchUrl(uri);
                          }
                        },
                        onThirdTap: () {
                          // const url = "https://wayalinks.freshdesk.com/support/home";
                          // var encoded = Uri.encodeFull(url);
                          // launchURL(encoded);
                          Get.to(() => const TicketSupport());
                          // const url = "https://wayalinks.freshdesk.com/support/home";
                          //var encoded = Uri.encodeFull(url);
                          //launchURL(encoded);
                        },
                      ),
                      isScrollControlled: true);
                  //
                },
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.contact_support_rounded, size: 20, color: Colors.white),
                    SizedBox(width: 4),
                    Text(
                      'Support',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.normal,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void launchURL(String url) async {
    try {
      // await customtab.launch(
      //   url,
      //   customTabsOption: customtab.CustomTabsOption(
      //     toolbarColor: getAppColor(AppColors.primary),
      //     enableDefaultShare: true,
      //     enableUrlBarHiding: true,
      //     showPageTitle: true,
      //   ),
      //   safariVCOption: customtab.SafariViewControllerOption(
      //     preferredBarTintColor: getAppColor(AppColors.primary),
      //     preferredControlTintColor: getAppColor(Colors.white),
      //     barCollapsingEnabled: true,
      //     entersReaderIfAvailable: false,
      //     dismissButtonStyle: customtab.SafariViewControllerDismissButtonStyle.close,
      //   ),
      // );
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}

// ignore_for_file: prefer_const_constructors, avoid_print

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
//import 'package:store_redirect/store_redirect.dart';
import 'package:get_storage/get_storage.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:salesiq_mobilisten/launcher.dart';
import 'package:salesiq_mobilisten/salesiq_mobilisten.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/dialog_box.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/drawer.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/customers/controller/customer_controller.dart';
import 'package:wayaquick/features/homepage/widgets/homepage_features.dart';
import 'package:wayaquick/features/homepage/widgets/last_settlement.dart';
import 'package:wayaquick/features/homepage/widgets/merchant_metric.dart';
import 'package:wayaquick/features/homepage/widgets/next_settlement.dart';
import 'package:wayaquick/features/homepage/widgets/total_revenue.dart';
import 'package:wayaquick/features/kyc/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc2/views/update_biz_info.dart';
import 'package:wayaquick/features/notifications/controller/notification_controller.dart';
import 'package:wayaquick/features/onboarding/views/waya_get_started.dart';
import 'package:wayaquick/features/payment_link/controller/payment_link_controller.dart';
import 'package:wayaquick/features/settings/views/manage_kyc.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';

import '../../../core/helpers/get_storage.dart';
import '../../../constants/dark_mode_helper.dart';
import '../../auth/model/user_model.dart';
import '../widgets/refer_and_earn.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  final introdata = GetStorage();

  //final _authController = Get.put(WayaQuickAuthController());

  bool testMode = true;

  final TransactionController _transactionController = Get.put(TransactionController());

  final NotificationControllerWayaQuick _notificationController = Get.put(NotificationControllerWayaQuick());

  final KYCController _kycController2 = Get.put(KYCController());

  final CustomerController _customerController = Get.put(CustomerController());

  final PaymentLinkController _paymentLinkController = Get.put(PaymentLinkController());

  final _authController = Get.find<WayaQuickAuthController>();
  final _kycController = Get.put(KycController());

  TextStyle dialogstyle = TextStyle(fontSize: 22, fontFamily: 'Lato', fontWeight: FontWeight.w700);

String shortText(String? text, {int max = 10}) {
  if (text == null || text.isEmpty) return '';
  return text.length > max ? text.substring(0, max) : text;
}

  @override
  void initState() {
    permissionHandler();
    showWelcome();
    checkUpdate(context);

    ZohoSalesIQ.launcher.show(VisibilityMode.never);
    // SessionTimeout.monitorSession(logout: () {
    //   if (_authController.pubspecPackageName == 'wayaquick') {
    //     Get.offAll(() => const LoginSessionTimeout());
    //     DialogHelper.showSessionTimeoutDialog();
    //   }
    // });
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _authController.getMerchantId();
      if (_authController.profileSubscription.cacAccount!) {
        _kycController2.getCACKycLevel(onSucess: onSuccess);
      } else {
        _kycController2.getKycLevel(onSucess: onSuccess);
      }

      _refreshIndicatorKey.currentState?.show();
    });

    super.initState();
  }

  void permissionHandler() async {
    await [Permission.photos, Permission.storage, Permission.photosAddOnly].request();
  }

  void showWelcome() {
    var result = introdata.read("showWelcome");
    if (result == false) {
      Timer(const Duration(seconds: 4), () => showWelcomeDialoge());
    }
    introdata.write("showWelcome", true);
  }

  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = GlobalKey<RefreshIndicatorState>();

  void onSuccess() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var userId = LocalStorage.getUserId();
    print(userId);
    var userModel = UserModel.fromMap(jsonDecode(_authController.introdata.read("userModel")));
    String? merchantId = introdata.read('merchantId');
    String? merchantName = introdata.read('merchantName');
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: getAppColor(AppColors.primary2),
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
          systemNavigationBarColor: getAppColor(AppColors.black),
          systemNavigationBarIconBrightness: Brightness.dark),
      child: SafeArea(
        child: Scaffold(
            appBar: AppBar(
              elevation: 4.0,
              shadowColor: Colors.black.withOpacity(0.4),
              title: GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(
                          text: merchantId == ''
                              ? Get.find<WayaQuickAuthController>().usersModel.merchantId ?? ""
                              : merchantId ?? ""))
                      .then((_) {
                    showSnackBar(title: 'Success', content: 'Secret key copied to clipboard');
                  });
                },
                child: SizedBox(
                  // height: 5,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                     merchantId == ''
    ? Obx(
        () => Text(
          'Merchant: ${shortText(Get.find<WayaQuickAuthController>().usersModel.merchantName)}...',
          style: Theme.of(context)
              .textTheme
              .headlineMedium
              ?.copyWith(fontSize: 11, color: kPrimaryColor),
        ),
      )
    : Text(
        'Merchant Name: ${shortText(merchantName)}...',
        style: Theme.of(context)
            .textTheme
            .headlineMedium
            ?.copyWith(fontSize: 11, color: kPrimaryColor),
      ),

                      Icon(Icons.copy_rounded, color: getAppColor(Colors.black), size: Get.width * 0.04),
                    ],
                  ),
                ),
              ),
              titleSpacing: 0,
              leading: IconButton(
                  //  iconSize: 20,
                  onPressed: () {
                    if (_scaffoldKey.currentState!.isDrawerOpen == false) {
                      _scaffoldKey.currentState!.openDrawer();
                    } else {
                      _scaffoldKey.currentState!.openEndDrawer();
                    }
                    //Scaffold.of(context).openDrawer();
                  },
                  icon: Icon(
                    Icons.dehaze,
                    // size: 30,
                    color: getAppColor(Colors.black),
                  )),
              actions: [
                /*   Obx(
                  () => SizedBox(
                    height: 10,
                    width: 20,
                    child: Transform.scale(
                      scale: 0.7,
                      child: Switch(
                        value: _authController.isTestLive.value,
                        onChanged: (value) {
                          // _authController.toggle2FA();
                          _authController.isTestLive.value = value;
                        },
                        activeColor: primaryColor,
                      ),
                    ),
                  ),
                ), */
                SizedBox(
                  width: 20,
                ),
                Text(
                  testMode ? 'Test Mode' : 'Live Mode',
                  style: TextStyle(
                      color: getAppColor(testMode ? AppColors.primary : AppColors.greenColor),
                      fontWeight: FontWeight.bold,
                      fontSize: 12),
                ),
                SizedBox(
                  width: 5,
                ),
                // Switch(
                //     activeColor: primaryColor,
                //     inactiveThumbColor: getAppColor(Colors.grey),
                //     value: true,
                //     onChanged: (value) {
                //       setState(() {
                //         showKYCDialog(context);
                //       });
                //     }),
                // Center(
                //   child: Text(
                //     testMode ? 'Test Mode' : 'Live Mode',
                //     style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                //           fontSize: 12,
                //           color: getAppColor(Colors.black),
                //         ),
                //   ),
                // ),
                SizedBox(
                  width: 10,
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(() => const WayaGetStarted());
                  },
                  child: Icon(
                    Icons.help_outline,
                    color: Colors.black,
                  ),
                ),

                SizedBox(
                  width: 15,
                ),

                GestureDetector(
                  onTap: () {
                    Get.to(() => const WayaGetStarted());
                  },
                  child: Icon(
                    Icons.notifications_none_outlined,
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  width: 15,
                ),
                /*Image.asset(
                  notifPng,
                  height: 20,
                  width: 20,
                ),
                SizedBox(
                  width: 10,
                ),*/
              ],
              backgroundColor: Colors.transparent,
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1), // Optional shadow
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
              systemOverlayStyle: SystemUiOverlayStyle(
                  statusBarColor: getAppColor(AppColors.white),
                  statusBarIconBrightness: getAppBrightness(),
                  statusBarBrightness: getAppBrightness(),
                  systemNavigationBarColor: getAppColor(AppColors.white),
                  systemNavigationBarIconBrightness: getAppBrightness()),
            ),
            body: Scaffold(
              backgroundColor: getAppColor(Colors.white),
              key: _scaffoldKey,
              drawer: WayaDrawer(context: context),
              body: Padding(
                padding: EdgeInsets.symmetric(vertical: 0, horizontal: 15),
                child: RefreshIndicator(
                  key: _refreshIndicatorKey,
                  onRefresh: () async {
                    _transactionController.getTransactionSettlements(onSuccess: onSuccess);
                    _transactionController.getSettlementStats();
                    return Future<void>.delayed(const Duration(seconds: 5));
                  },
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // kycCheck(),
                        SizedBox(
                          height: 10,
                        ),
                        TotalRevenue(transactionController: _transactionController),
                        SizedBox(
                          height: 5,
                        ),
                        MerchantMetrics(transactionController: _transactionController),
                        SizedBox(
                          height: 20,
                        ),
                        HomePageFeatures(),
                        SizedBox(
                          height: 10,
                        ),
                        LastSettlement(transactionController: _transactionController),
                        SizedBox(
                          height: 10,
                        ),
                        NextSettlement(transactionController: _transactionController),
                        SizedBox(
                          height: 15,
                        ),
                        //  OtherWayaBusinesses(),
                        SizedBox(
                          height: 10,
                        ),
                        ReferAndEarn(),
                        SizedBox(
                          height: 60,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )),
      ),
    );
  }

  Widget updateKycBiz({required Function() onpressed}) {
    return GestureDetector(
      onTap: onpressed,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromRGBO(235, 87, 87, 0.1),
        ),
        child: Row(
          children: [
            Icon(Icons.add_alert, color: primaryColor),
            const SizedBox(
              width: 15,
            ),
            Expanded(
              child: Text(
                'Click here to update your kyc information to start performing transactions',
                style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget kycCheck() {
    if (_kycController2.kycLevel == null) {
      if (_authController.profileSubscription.cacAccount!) {
        if (_kycController2.isKycDone) {
          return updateKycBiz(onpressed: () {
            Get.to(() => const UpdateBizInfo());
          });
        }
        return const SizedBox.shrink();
      }
      return const SizedBox.shrink();
    } else if (_kycController2.kycLevel!.kycTier.name == 'TIER_1') {
      return kycContainer(
          text: 'BVN',
          onpressed: () {
            Get.to(() => const ManageKYC());
          });
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget kycContainer({required String text, required Function() onpressed}) {
    return GestureDetector(
      onTap: onpressed,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromRGBO(235, 87, 87, 0.1),
        ),
        child: Row(
          children: [
            Icon(Icons.add_alert, color: primaryColor),
            const SizedBox(
              width: 15,
            ),
            Expanded(
              child: Text(
                'Click here to verify your $text to start performing transactions',
                style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }

  void checkUpdate(BuildContext context) async {
    const appleId = '1658554439';
    const playStoreId = 'ng.wayapos'; // If this value is null, its packagename will be considered
    const country = 'ng';
    // final newVersionPlus = NewVersionPlus(
    //     androidId: playStoreId,
    //     iOSId: appleId,
    //     iOSAppStoreCountry: country
    // );
    // final status = await newVersionPlus.getVersionStatus();
    // if(status!.canUpdate){
    //   UpdateDialog();
    //   //show the dialog here
    // }
    //newVersionPlus.showAlertIfNecessary(context: context);
  }
}

class UpdateDialog extends StatelessWidget {
  var title;
  late BuildContext dialogContext;

  UpdateDialog({super.key});

  @override
  Widget build(BuildContext context) {
    dialogContext = context;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SizedBox(
        height: 360,
        child: Column(
          children: [
            Expanded(
              child: Container(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                            onPressed: () {
                              Navigator.pop(dialogContext);
                            },
                            icon: Icon(
                              Icons.close,
                              color: getAppColor(Colors.white),
                            )),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(90)),
                      height: 120,
                      child: Center(
                        child: Image.asset(loud),
                      ),
                    ),
                  ],
                ),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                        bottomLeft: Radius.circular(100),
                        bottomRight: Radius.circular(100)),
                    gradient: LinearGradient(
                      colors: [Colors.deepOrange, getAppColor(Colors.black)],
                    )),
              ),
            ),
            Expanded(
              child: Container(
                color: getAppColor(Colors.white),
                child: Column(
                  children: [
                    SizedBox(height: 15),
                    Text(
                      "New Update Available!",
                      style: TextStyle(color: getAppColor(Colors.black), fontSize: 13, fontWeight: FontWeight.w900),
                    ),
                    SizedBox(height: 20),
                    Text(
                      textAlign: TextAlign.center,
                      "Wayapos have been updated with a \n new version, kindly update your app to \n get the new features",
                      style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(90)),
                      width: 200,
                      child: ElevatedButton(
                          onPressed: () {
                            // if(Platform.isAndroid){
                            //   StoreRedirect.redirect(
                            //       androidAppId: 'ng.wayapos',iOSAppId: ''
                            //   );
                            //   if(Platform.isIOS){
                            //     StoreRedirect.redirect(
                            //         androidAppId: '',iOSAppId: '1658554439'
                            //     );
                            //   }
                            // }
                          },
                          child: Text("Update Now!")),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

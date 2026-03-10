// ignore_for_file: prefer_const_constructors

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/auth/controller/account_controller.dart';
import 'package:wayaquick/features/kyc/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc2/views/update_biz_info.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_styles.dart';
import '../../constants/dark_mode_helper.dart';
import '../../features/auth/controller/auth_controller.dart';
import '../../features/auth/model/user_model.dart';
import '../../features/auth/views/profile_update.dart';
import '../../main.dart';
import '../helpers/assets.dart';
import '../helpers/custom_svg.dart';
import '../network/my_pref.dart';

class WayaDrawer extends StatefulWidget {
  const WayaDrawer({Key? key, required this.context}) : super(key: key);

  final BuildContext context;
  @override
  State<WayaDrawer> createState() => _WayaDrawerState();
}

class _WayaDrawerState extends State<WayaDrawer> {
  final _bankAccountController = Get.find<BankController>();
  final _authController = Get.find<WayaQuickAuthController>();
  final _kycController = Get.find<KycController>();

  final _kycController2 = Get.find<KYCController>();

  // KYCController())

  final TextEditingController _kycStatus = TextEditingController();

  final introdata = GetStorage();

  @override
  void initState() {
    super.initState();
  }

  void onSuccess() {
    setState(() {});
  }

  bool toggleOn = false;
  @override
  Widget build(BuildContext context) {
    var userModel = UserModel.fromMap(jsonDecode(_authController.introdata.read("userModel")));
    String? localAcc = introdata.read('account number');
    //String? local_ref = introdata.read('reference code');
    String? localName = introdata.read('name');
    if (kDebugMode) {
      print(localAcc);
    }
    print(_kycController.kyc.approvalStatus);
    return Drawer(
      width: 0.8.sw,
      backgroundColor: getAppColor(AppColors.white),
      surfaceTintColor: getAppColor(AppColors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(
          right: Radius.circular(5), // Adjust this value for smaller radius
        ),
      ),
      child: GetBuilder<KycController>(
          id: 'kycUpdate',
          builder: (homeController) {
            ScreenUtil.init(context);
            return Scaffold(
              backgroundColor: getAppColor(AppColors.white),
              body: Column(
                children: [
                  Container(
                    color: getAppColor(AppColors.background),
                    padding: EdgeInsets.only(top: 10, left: 10, right: 15),
                    height: 0.15.sh,
                    //color: Color.fromRGBO(244, 240, 240, 1),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 25.h,
                          backgroundColor: getAppColor(Colors.black).withOpacity(.05),
                          child: userModel.profileImage == '' || userModel.profileImage == null
                              ? Container(
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: CustomSvg(assetName: personImage),
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: SizedBox(
                                    width: Get.width,
                                    height: Get.height,
                                    child: Image.network(
                                      userModel.profileImage!,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: Get.width * 0.3,
                                  child: Text(
                                    '${userModel.lastName} ${userModel.firstName}',
                                    style: TextStyle(
                                      fontSize: Get.textScaleFactor * 14,
                                      color: getAppColor(AppColors.black),
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.to(() => ProfileUpdate());
                                  },
                                  child: Icon(
                                    Icons.edit,
                                    color: kPrimaryColor,
                                    size: 10,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 4,
                            ),
                            Container(
                              padding: EdgeInsets.all(0),
                              // color: Color.fromRGBO(226, 226, 226, 1),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Account No: ',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12.sp,
                                          color: getAppColor(AppColors.onBackground),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 3,
                                      ),
                                      // Row(
                                      //   children: [
                                      //     Text(
                                      //       userModel.referenceCode ?? '',
                                      //       style: TextStyle(
                                      //           color: kPrimaryColor, fontSize: 10.sp, fontWeight: FontWeight.w500),
                                      //     ),
                                      //     SizedBox(
                                      //       width: 10,
                                      //     ),
                                          /*  GestureDetector(
                                            onTap: () {
                                              Clipboard.setData(
                                                ClipboardData(
                                                    text:
                                                        'Referral code is ${userModel.referenceCode ?? ''} '),
                                              ).then((_) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    elevation: 50,
                                                    backgroundColor:
                                                        kPrimaryColor,
                                                    content: const Text(
                                                        "Referral code copied to clipboard"),
                                                  ),
                                                );
                                              });
                                            },
                                            child: Icon(
                                              Icons.copy,
                                              size: 12,
                                              color: kPrimaryColor,
                                            ),
                                          ), */
                                      //   ],
                                      // ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      // Row(
                                      //   mainAxisAlignment:
                                      //       MainAxisAlignment.spaceBetween,
                                      //   children: [
                                      //     Text(
                                      //       'KYC Status:',
                                      //       style: TextStyle(
                                      //         fontWeight: FontWeight.bold,
                                      //         fontSize: Get.textScaleFactor * 11,
                                      //         color: getAppColor(
                                      //             AppColors.onBackground),
                                      //       ),
                                      //     ),
                                      //     SizedBox(
                                      //       width: 5,
                                      //     ),
                                      //     _kycController.kyc.approvalStatus != null
                                      //         ? Text(
                                      //             _kycController
                                      //                 .kyc.approvalStatus!,
                                      //             style: TextStyle(
                                      //               fontSize:
                                      //                   Get.textScaleFactor * 10,
                                      //               color: getAppColor(
                                      //                   AppColors.onBackground),
                                      //             ),
                                      //           )
                                      //         : Text(
                                      //             'N/A',
                                      //             style: TextStyle(fontSize: 12),
                                      //           )
                                      //   ],
                                      // ),
                                    ],
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: Color(0xffE2E2E2), // Background color
                                      borderRadius: BorderRadius.circular(8), // Rounded corners
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Referral Code: ',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 10.sp,
                                            color: getAppColor(AppColors.onBackground),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 3,
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              userModel.referenceCode ?? '',
                                              style: TextStyle(
                                                  color: kPrimaryColor,
                                                  fontSize: Get.textScaleFactor * 10,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            SizedBox(
                                              width: 10,
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                Clipboard.setData(
                                                  ClipboardData(
                                                      text: 'Referral code is ${userModel.referenceCode ?? ''} '),
                                                ).then((_) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      elevation: 50,
                                                      backgroundColor: kPrimaryColor,
                                                      content: const Text("Referral code copied to clipboard"),
                                                    ),
                                                  );
                                                });
                                              },
                                              child: Icon(
                                                Icons.copy_outlined,
                                                size: 12,
                                                color: kPrimaryColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        // Row(
                                        //   mainAxisAlignment:
                                        //       MainAxisAlignment.spaceBetween,
                                        //   children: [
                                        //     Text(
                                        //       'KYC Status:',
                                        //       style: TextStyle(
                                        //         fontWeight: FontWeight.bold,
                                        //         fontSize: Get.textScaleFactor * 11,
                                        //         color: getAppColor(
                                        //             AppColors.onBackground),
                                        //       ),
                                        //     ),
                                        //     SizedBox(
                                        //       width: 5,
                                        //     ),
                                        //     _kycController.kyc.approvalStatus != null
                                        //         ? Text(
                                        //             _kycController
                                        //                 .kyc.approvalStatus!,
                                        //             style: TextStyle(
                                        //               fontSize:
                                        //                   Get.textScaleFactor * 10,
                                        //               color: getAppColor(
                                        //                   AppColors.onBackground),
                                        //             ),
                                        //           )
                                        //         : Text(
                                        //             'N/A',
                                        //             style: TextStyle(fontSize: 12),
                                        //           )
                                        //   ],
                                        // ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      // const CustomSvg(
                                      //   assetName: tiermark,
                                      //   height: 15,
                                      //   width: 15,
                                      // ),
                                      // const SizedBox(
                                      //   width: 5,
                                      // ),
                                      _kycController2.kycLevel == null
                                          ? GestureDetector(
                                              onTap: () {
                                                if (_authController.profileSubscription.cacAccount!) {
                                                  Get.to(() => const UpdateBizInfo());
                                                }
                                              },
                                              child: Text(
                                                'Update Kyc',
                                                style: TextStyle(
                                                    decoration: TextDecoration.underline,
                                                    color: kPrimaryColor,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600),
                                              ),
                                            )
                                          : Text(
                                              "Tier: ${_kycController2.kycLevel!.kycTier.name.replaceAll('_', ' ')}",
                                              style: const TextStyle(
                                                  color: Color.fromRGBO(0, 0, 0, 0.6),
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600),
                                            )
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  Divider(),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.only(
                        right: 15.0,
                      ),
                      child: Column(
                        children: [
                          Flexible(
                            child: ListView.separated(
                                separatorBuilder: (context, index) {
                                  return Divider();
                                },
                                itemCount: navbar.length,
                                itemBuilder: (context, index) {
                                  var item = navbar[index];
                                  return GestureDetector(
                                    onTap: () {
                                      item.onTap();
                                    },
                                    child: ListTile(
                                      contentPadding: EdgeInsets.all(0),
                                      minLeadingWidth: 10,
                                      leading: Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                                        child: SvgPicture.asset(
                                          'assets/images/${item.icon}.svg',
                                          // width: 60,
                                          // height: 60,
                                          // fit: BoxFit.fitHeight,
                                          //color: kPrimaryColor,
                                        ),
                                      ),
                                      title: Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                                        child: Text(
                                          item.text,
                                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                                fontSize: 14,
                                                color: getAppColor(AppColors.onBackground),
                                              ),
                                        ),
                                      ),
                                      subtitle: Text(
                                        item.subtitle,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: getAppColor(AppColors.onBackground),
                                        ),
                                      ),
                                      trailing: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 15.0,
                                        ),
                                        child: Icon(Icons.arrow_right),
                                      ),
                                      //isThreeLine: true,
                                    ),
                                  );
                                }),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(),
                  Container(
                    padding: EdgeInsets.only(left: 15),
                    height: 120,
                    //color: getAppColor(Colors.white),
                    child: Column(
                      children: [
                        // Row(
                        //   children: [
                        //     Text(
                        //       'Enable dark mode',
                        //       style: Theme.of(context)
                        //           .textTheme
                        //           .headline4
                        //           ?.copyWith(fontSize: 18),
                        //     ),
                        //     SizedBox(width: 15),
                        //     Obx(() =>
                        //         Switch(value: _authController.isDarkMode.value,
                        //             onChanged: (value){
                        //               _authController.toggleTheme();
                        //             })
                        //     ),
                        // Switch(
                        //     activeColor: Colors.green,
                        //     value: toggleOn,
                        //     onChanged: (val) {
                        //       setState(() {
                        //         toggleOn = !toggleOn;
                        //       });
                        //     })
                        //  ],
                        // ),
                        //Divider(),
                        Stack(
                          alignment: Alignment.centerRight,
                          children: [
                            _TextButton(
                                leading: const SizedBox.shrink(),
                                text: "Dark Mode",
                                onPressed: () {
                                  var darkMode = MyPref.darkMode.val;
                                  MyPref.darkMode.val = !darkMode;
                                  AppBuilder.of(widget.context)!.rebuild();
                                }),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.018),
                              child: Switch(
                                value: MyPref.darkMode.val,
                                onChanged: (val) {
                                  MyPref.darkMode.val = val;
                                  AppBuilder.of(widget.context)!.rebuild();
                                  //rebuildUI(widget.context);
                                },
                                activeColor: AppColors.primary,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        GestureDetector(
                          onTap: () {
                            _authController.signOut();
                          },
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                'assets/images/logout.svg',
                              ),
                              SizedBox(width: 15),
                              Text(
                                'LOG OUT',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontSize: 18, color: kPrimaryColor),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
    );
  }

  void rebuildUI(BuildContext context) {
    void rebuild(Element e) {
      e.markNeedsBuild();
      e.visitChildren(rebuild);
    }

    (context as Element).visitChildren(rebuild);
  }
}

class _TextButton extends StatelessWidget {
  final Widget leading;
  final String text;
  final Function() onPressed;
  const _TextButton({required this.text, required this.onPressed, required this.leading});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: Get.height * 0.018),
        child: Row(children: [
          leading,
          const SizedBox(
            width: 15,
          ),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: AppTextStyle.headline4.copyWith(
                color: getAppColor(Colors.black),
                fontSize: 16 * Get.textScaleFactor * 0.90,
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

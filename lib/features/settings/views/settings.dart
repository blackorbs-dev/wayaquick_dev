import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/model/merchant_model.dart';
import 'package:wayaquick/features/auth/model/user_model.dart';
import 'package:wayaquick/features/kyc/views/kyc_summary.dart';
import 'package:wayaquick/features/payment_link/views/payment_preference_page.dart';
import 'package:wayaquick/features/payment_link/views/settlement_type_payment_page.dart';
import 'package:wayaquick/features/settings/controller/settings_controller.dart';
import 'package:wayaquick/features/settings/model/settlement_account_model.dart';
import 'package:wayaquick/features/settings/views/settlement_account.dart';
import 'package:wayaquick/features/virtual_account/views/dynamic_account.dart';
import 'package:wayaquick/features/virtual_account/views/static_account.dart';
import 'package:wayaquick/features/virtual_account/views/virtual_account_home.dart';

import '../../../core/helpers/utils.dart';
import '../../../constants/app_styles.dart';
import '../../../constants/dark_mode_helper.dart';
import '../../auth/views/security.dart';
import '../global_views/app_avatar.dart';
import '../global_views/app_button.dart';
import 'notifications.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<Settings> {
  final _authController = Get.find<WayaQuickAuthController>();
  final _settingsController = Get.put(SettingsController());
  SettlementAccountModel? selectedValue;

  bool businessEmailAddress = false;
  bool teamMembers = false;
  bool specificUsers = false;
  bool cancelSubscriptions = false;
  bool allowCardPay = false;
  bool allowBankPay = false;
  bool allowUssdPay = false;
  bool allowWalletPay = false;
  bool allowPayAttitude = false;
  bool emailMe = false;
  bool emailCustomer = false;
  String? selectedOption;

  final int _radioValue = -1;
  final bool _instantDropdownVisible = false;
  final bool _othersDropdownVisible = false;
  final bool _scheduleVisible = false;
  final bool _textFieldVisible = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _settingsController.getAllSettlementAccount(onSuccess: () {
        setState(() {});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    var userModel = UserModel.fromMap(jsonDecode(_authController.introdata.read("userModel")));
    var merchantModel = MerchantModel.fromMap(jsonDecode(_authController.introdata.read("merchantModel")));
    print("object");
    print(merchantModel.toMap());
    print("object");

    ScreenUtil.init(context);
    return GetBuilder<SettingsController>(
        id: 'PrimaryAccount',
        builder: (settingsController) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                'Settings',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
              ),
              actions: [
                Text(_authController.isTestLive.value ? 'Live Mode' : 'Test Mode'),
                Obx(
  () => Switch(
    value: _authController.isTestLive.value,
    onChanged: (value) {
        _authController.toggle2FA();
        _authController.isTestLive.value = value;
    },

    activeColor: primaryColor,          // Thumb when ON
    inactiveThumbColor: Colors.white,   // Thumb when OFF

    // ✅ TRACK / BORDER NEVER CHANGES
    trackColor: MaterialStateProperty.resolveWith<Color>(
      (states) {
        return Colors.grey.shade400; // Fixed border/track color
      },
    ),
  ),
),
              ],
              foregroundColor: getAppColor(Colors.white),
              backgroundColor: Theme.of(context).primaryColor,
              elevation: 0,
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: Get.height * 0.02),
                  Center(
                    child: Container(
                      width: Get.width * 0.2,
                      height: Get.width * 0.2,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: getAppColor(Colors.white), width: 2),
                      ),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: AppAvatar(
                          imgUrl: userModel.profileImage.toString(),
                        ),
                        onPressed: () {
                          //Get.to(() => const Profile(),binding: WayagramBinding());
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${userModel.firstName} ${userModel.lastName}',
                    style: TextStyle(
                      color: getAppColor(Colors.black),
                      fontSize: Get.width * 0.04,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "${userModel.email}",
                    style: TextStyle(
                      color: getAppColor(AppColors.grayColor),
                      fontSize: Get.width * 0.035,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Your Referral Code:",
                    style: TextStyle(
                      color: getAppColor(Colors.black),
                      fontSize: Get.width * 0.035,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: Get.width * 0.62,
                    child: AppButton(
                      title: userModel.referenceCode.toString(),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: userModel.referenceCode.toString())).then((_) {
                          showSnackBar(title: 'Success', content: 'Referral copied to clipboard');
                        });
                      },
                      borderRadius: 10,
                      fontColor: Colors.blue,
                      fontSize: Get.width * 0.04,
                      bckgrndColor: getAppColor(AppColors.background),
                      border: Border.all(color: getAppColor(AppColors.background), width: 1),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      leading: Icon(Icons.copy_rounded, color: Colors.blue, size: Get.width * 0.04),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Bank account Number:",
                    style: TextStyle(
                      color: getAppColor(Colors.black),
                      fontSize: Get.width * 0.035,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: Get.width * 0.62,
                    child: AppButton(
                      title: _settingsController.accountNumber.value,
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: _settingsController.accountNumber.value)).then((_) {
                          showSnackBar(title: 'Success', content: 'Bank account number copied to clipboard');
                        });
                      },
                      borderRadius: 10,
                      fontColor: Colors.blue,
                      fontSize: Get.width * 0.04,
                      bckgrndColor: getAppColor(AppColors.background),
                      border: Border.all(color: getAppColor(AppColors.background), width: 1),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      leading: Icon(Icons.copy_rounded, color: Colors.blue, size: Get.width * 0.04),
                    ),
                  ),
                  const SizedBox(height: 5),
                  //  SizedBox(height: Get.height * 0.05),
                  /* 
                    introdata.write('merchantPublicTestKey',model!.merchantPublicTestKey);
                     introdata.write('merchantSecretKey',model!.merchantSecretKey);
                   */
                  Column(
                    children: [
                      // _TextButton(
                      //     text: "Edit Profile",
                      //     subtitle: "Update your profile",
                      //     onPressed: () {
                      //       Get.to(const ProfileUpdate());
                      //     }),
                      SizedBox(height: Get.height * 0.02),
                      // _TextButton(
                      //     text: "KYC Verification",
                      //     subtitle: "Uploading your KYC documents",
                      //     onPressed: () {
                      //       Get.to(const ManageKYC());
                      //     }),


                      _TextButton(
                          text: "Virtual Account",
                          onPressed: () {
                           Get.to(() =>  VirtualAccountsHome());
                            // Get.to(const ProfileInformation());
                          },
                          subtitle: "Create a dedicated WayaBank account"),
                      _TextButton(
                          text: "Submit KYC",
                          onPressed: () {
                            Get.to(() => const KycSummary());
                            // Get.to(const ProfileInformation());
                          },
                          subtitle: "Submiting your KYC documents"),
                      SizedBox(height: Get.height * 0.02),
                      _TextButton(
                          text: "Settlement Accounts",
                          subtitle: "Add your settlement accounts",
                          onPressed: () {
                            Get.to(const SettlementAccount());
                          }),
                      SizedBox(height: Get.height * 0.02),
                      _TextButton(
                          text: 'Payment Preference',
                          onPressed: () {
                            Get.to(() => const PaymentPreferencePage());
                          },
                          subtitle: 'Set your preference for payments'),
                      SizedBox(height: Get.height * 0.02),
                      _TextButton(
                          text: 'Change Settlement Accounts',
                          onPressed: () {
                            Get.to(() => const SettlementTypePaymentPage());
                          },
                          subtitle: 'Manage your settlement accounts'),
                      SizedBox(height: Get.height * 0.02),
                      _TextButton(
                          text: "Notification",
                          subtitle: "Manage your notifications",
                          onPressed: () {
                            Get.to(const NotificationSetting());
                          }),
                      SizedBox(height: Get.height * 0.02),
                      _TextButton(
                          text: "Security",
                          subtitle: "Manage your security settings",
                          onPressed: () {
                            Get.to(() => const Security());
                          }),
                      SizedBox(height: Get.height * 0.02),

                      SizedBox(height: Get.height * 0.02),
                      Container(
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
                        child: Column(
                          children: [
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 5.0),
                              child: ListTile(
                                title: Text(
                                  'Test Mode',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Clipboard.setData(ClipboardData(
                                  text: !_authController.isTestLive.value
                                      ? merchantModel.merchantPublicTestKey!
                                      : merchantModel.merchantProductionSecretKey!,
                                )).then((_) {
                                  showSnackBar(title: 'Success', content: 'Public key copied to clipboard');
                                });
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(width: Get.width * 0.07),
                                  Text(
                                    'Public Key',
                                    style: TextStyle(
                                      color: getAppColor(Colors.black),
                                      fontSize: Get.width * 0.03,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: Get.width * 0.04),
                                  Text(
                                    merchantModel.merchantPublicTestKey!,
                                    style: TextStyle(
                                      color: getAppColor(Colors.black),
                                      fontSize: Get.width * 0.02,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: Get.width * 0.03),
                                  Icon(Icons.copy_rounded, color: Colors.blue, size: Get.width * 0.04),
                                ],
                              ),
                            ),
                            SizedBox(height: Get.height * 0.02),
                            GestureDetector(
                              onTap: () {
                                Clipboard.setData(ClipboardData(
                                  text: merchantModel.merchantSecretTestKey!,
                                )).then((_) {
                                  showSnackBar(title: 'Success', content: 'Secret key copied to clipboard');
                                });
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(width: Get.width * 0.07),
                                  Text(
                                    'Secret Key',
                                    style: TextStyle(
                                      color: getAppColor(Colors.black),
                                      fontSize: Get.width * 0.03,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: Get.width * 0.04),
                                  Text(
                                    merchantModel.merchantSecretTestKey!,
                                    style: TextStyle(
                                      color: getAppColor(Colors.black),
                                      fontSize: Get.width * 0.02,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: Get.width * 0.03),
                                  Icon(Icons.copy_rounded, color: Colors.blue, size: Get.width * 0.04),
                                ],
                              ),
                            ),
                            if (_authController.isTestLive.value)
                              Column(
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 5.0),
                                    child: ListTile(
                                      title: Text(
                                        'Live Mode',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Clipboard.setData(ClipboardData(
                                        text: merchantModel.merchantPublicTestKey!,
                                      )).then((_) {
                                        showSnackBar(title: 'Success', content: 'Public key copied to clipboard');
                                      });
                                    },
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        SizedBox(width: Get.width * 0.07),
                                        Text(
                                          'Public Key',
                                          style: TextStyle(
                                            color: getAppColor(Colors.black),
                                            fontSize: Get.width * 0.03,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(width: Get.width * 0.04),
                                        Text(
                                          merchantModel.merchantProductionSecretKey ?? "",
                                          style: TextStyle(
                                            color: getAppColor(Colors.black),
                                            fontSize: Get.width * 0.02,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(width: Get.width * 0.04),
                                        SizedBox(width: Get.width * 0.03),
                                        Icon(Icons.copy_rounded, color: Colors.blue, size: Get.width * 0.04),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: Get.height * 0.02),
                                  GestureDetector(
                                    onTap: () {
                                      Clipboard.setData(ClipboardData(
                                        text: merchantModel.merchantSecretTestKey!,
                                      )).then((_) {
                                        showSnackBar(title: 'Success', content: 'Secret key copied to clipboard');
                                      });
                                    },
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        SizedBox(width: Get.width * 0.07),
                                        Text(
                                          'Secret Key',
                                          style: TextStyle(
                                            color: getAppColor(Colors.black),
                                            fontSize: Get.width * 0.03,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(width: Get.width * 0.04),
                                        Text(
                                          merchantModel.merchantSecretKey ?? "",
                                          style: TextStyle(
                                            color: getAppColor(Colors.black),
                                            fontSize: Get.width * 0.02,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(width: Get.width * 0.03),
                                        Icon(Icons.copy_rounded, color: Colors.blue, size: Get.width * 0.04),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                          ],
                        ),
                      ),
                      SizedBox(height: Get.height * 0.1),
                    ],
                  ),
                  /*if(false)
                  Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Flexible(
                          child: ListView(
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              Align(
                                alignment: Alignment.topRight,
                                child: SizedBox(
                                    width: Get.width * 0.25,
                                    child: BtnElevated(
                                      child: const Text('Save Changes',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(fontSize: 11),),
                                      onPressed: () {
                                        //Navigator.pop(context);
                                        //Get.to(() => const CreateNewAccount());
                                      },
                                      btnRadius: 5,
                                      btnHeight: 30,
                                    )
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),*/
                ],
              ),
            ),
          );
        });
  }
}

class _TextButton extends StatelessWidget {
  final String text;
  final String subtitle;
  final Function() onPressed;
  const _TextButton({required this.text, required this.onPressed, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: EdgeInsets.only(left: Get.width * 0.025, right: Get.width * 0.025),
        child: Container(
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: Get.width * 0.7,
                child: Padding(
                  padding: EdgeInsets.only(left: Get.width * 0.025),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    SizedBox(
                      height: Get.height * 0.01,
                    ),
                    Text(
                      text,
                      maxLines: 1,
                      overflow: TextOverflow.clip,
                      style: AppTextStyle.bodyText1.copyWith(
                          color: getAppColor(Colors.black), fontSize: Get.width * 0.04, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.clip,
                      style: AppTextStyle.bodyText1.copyWith(color: getAppColor(Colors.black)),
                    ),
                    SizedBox(
                      height: Get.height * 0.01,
                    ),
                  ]),
                ),
              ),
              IconButton(
                  onPressed: onPressed,
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: getAppColor(Colors.black),
                    size: Get.width * 0.04,
                  ))
            ],
          ),
        ),
      ),
    );
  }
}

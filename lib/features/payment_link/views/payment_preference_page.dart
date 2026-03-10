import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/settings/controller/settings_controller.dart';
import 'package:wayaquick/features/settings/controller/withdrawal_controller.dart';
import 'package:wayaquick/features/settings/model/settlement_account_model.dart';
import 'package:wayaquick/features/settings/views/create_new_account.dart';
import 'package:wayaquick/features/settings/views/settlement_account.dart';

import '../../../constants/dark_mode_helper.dart';

class PaymentPreferencePage extends StatefulWidget {
  const PaymentPreferencePage({super.key});

  @override
  State<PaymentPreferencePage> createState() => _PaymentPreferencePageState();
}

class _PaymentPreferencePageState extends State<PaymentPreferencePage> with BaseController {
  final _authController = Get.find<WayaQuickAuthController>();
  final _settingsController = Get.put(SettingsController());
  final _withdrawController = Get.put<WithdrawalController>(WithdrawalController());
  

  bool businessEmailAddress = false;
  bool teamMembers = false;
  bool specificUsers = false;
  bool enableBankPayment = false;

  bool cancelSubscriptions = false;
  bool allowCardPay = false;
  bool allowBankPay = false;
  bool allowUssdPay = false;
  bool allowWalletPay = false;
  bool allowPayAttitude = false;
  bool emailMe = false;
  bool emailCustomer = false;
  bool settleToBankAccount = false;
  bool settleToWalletAccount = false;
  String? selectedOption;

  String? selectedStatus;
  final int _radioValue = -1;
  final bool _instantDropdownVisible = false;
  final bool _othersDropdownVisible = false;
  final bool _scheduleVisible = false;
  final bool _textFieldVisible = false;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _withdrawController.getConfiguredPaymentSettings(onSuccess: () {
        cloneRemotePaymentConfig();
      });
    });
    super.initState();
  }

  void cloneRemotePaymentConfig() {
    setState(() {
      emailMe = _withdrawController.paymentRemoteConfig.value?.emailMeForEveryTransaction ?? false;
      emailCustomer = _withdrawController.paymentRemoteConfig.value?.emailCustomerForEveryTransaction ?? false;
      businessEmailAddress =
          _withdrawController.paymentRemoteConfig.value?.sendNotificationToBusinessEmailAddressOnly ?? false;
      teamMembers = _withdrawController.paymentRemoteConfig.value?.sendNotificationToAllTeamMembers ?? false;
      specificUsers = _withdrawController.paymentRemoteConfig.value?.sendNotificationToSpecificUsersOnly ?? false;
      cancelSubscriptions = _withdrawController.paymentRemoteConfig.value?.allowCustomersToCancelSubscriptions ?? false;
      allowCardPay = _withdrawController.paymentRemoteConfig.value?.enableCardPayments ?? false;
      allowUssdPay = _withdrawController.paymentRemoteConfig.value?.enableUssdPayments ?? false;
      allowPayAttitude = _withdrawController.paymentRemoteConfig.value?.enablePayAttitudePayments ?? false;
      allowWalletPay = _withdrawController.paymentRemoteConfig.value?.enableWalletPayments ?? false;
      enableBankPayment = _withdrawController.paymentRemoteConfig.value?.enableBankPayments ?? false;
      settleToBankAccount = _withdrawController.paymentRemoteConfig.value?.settleToBankAccount ?? false;
      settleToWalletAccount = _withdrawController.paymentRemoteConfig.value?.settleToWalletAccount ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return BlurryModalProgressHUD(
        inAsyncCall: _withdrawController.isLoading2.value,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Settings',
              style:
                  Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
            ),
            foregroundColor: getAppColor(Colors.white),
            backgroundColor: Theme.of(context).primaryColor,
            elevation: 0,
          ),
          body: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              children: [
                Text(
                  'Transaction Option',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
                ),
                const SizedBox(
                  height: 2,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 8, bottom: 10, right: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        title: Text(
                          'Email me for every transaction',
                          style: TextStyle(fontSize: 12, color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                        ),
                        trailing: Switch.adaptive(
                            value: emailMe,
                            onChanged: (value) {
                              setState(() {
                                emailMe = !emailMe;
                              });
                            }),
                      ),
                      ListTile(
                        title: Text(
                          'Email customers for every transactions',
                          style: TextStyle(fontSize: 12, color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                        ),
                        trailing: Switch.adaptive(
                            value: emailCustomer,
                            onChanged: (value) {
                              setState(() {
                                emailCustomer = !emailCustomer;
                              });
                            }),
                      ),
                    ],
                  ),
                ),
                Text(
                  'Notifications',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
                ),
                const SizedBox(
                  height: 2,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 8, bottom: 10, right: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        title: Text(
                          'Send to business email address only',
                          style: TextStyle(fontSize: 12, color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                        ),
                        trailing: Switch.adaptive(
                            value: businessEmailAddress,
                            onChanged: (value) {
                              setState(() {
                                businessEmailAddress = !businessEmailAddress;
                              });
                            }),
                      ),
                      ListTile(
                        title: Text(
                          'Send to all team members',
                          style: TextStyle(fontSize: 12, color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                        ),
                        trailing: Switch.adaptive(
                            value: teamMembers,
                            onChanged: (value) {
                              setState(() {
                                teamMembers = !teamMembers;
                              });
                            }),
                      ),
                      ListTile(
                        title: Text(
                          'Send to specific users only',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: getAppColor(Colors.black)),
                        ),
                        trailing: Switch.adaptive(
                            value: specificUsers,
                            onChanged: (value) {
                              setState(() {
                                specificUsers = !specificUsers;
                              });
                            }),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  'Subscription Emails',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
                ),
                const SizedBox(
                  height: 2,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 8, bottom: 10, right: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        title: Text(
                          'Allow customers to cancel subscriptions',
                          style: TextStyle(fontSize: 12, color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                        ),
                        trailing: Switch.adaptive(
                            value: cancelSubscriptions,
                            onChanged: (value) {
                              setState(() {
                                cancelSubscriptions = !cancelSubscriptions;
                              });
                            }),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  'Preferred Payment Methods',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
                ),
                const SizedBox(
                  height: 2,
                ),
                Container(
                  padding: const EdgeInsets.only(left: 8, bottom: 10, right: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        title: Text(
                          'Enable Card Payments',
                          style: TextStyle(fontSize: 12, color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                        ),
                        trailing: Switch.adaptive(
                            value: allowCardPay,
                            onChanged: (value) {
                              setState(() {
                                allowCardPay = !allowCardPay;
                              });
                            }),
                      ),
                      ListTile(
                        title: Text(
                          'Enable USSD Payments',
                          style: TextStyle(fontSize: 12, color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                        ),
                        trailing: Switch.adaptive(
                            value: allowUssdPay,
                            onChanged: (value) {
                              setState(() {
                                allowUssdPay = !allowUssdPay;
                              });
                            }),
                      ),
                      ListTile(
                        title: Text(
                          'Enable PayAttitude Payments',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: getAppColor(Colors.black)),
                        ),
                        trailing: Switch.adaptive(
                            value: allowPayAttitude,
                            onChanged: (value) {
                              setState(() {
                                allowPayAttitude = !allowPayAttitude;
                              });
                            }),
                      ),
                      ListTile(
                        title: Text(
                          'Enable Wallet Payments',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: getAppColor(Colors.black)),
                        ),
                        trailing: Switch.adaptive(
                            value: allowWalletPay,
                            onChanged: (value) {
                              setState(() {
                                allowWalletPay = !allowWalletPay;
                              });
                            }),
                      ),
                      ListTile(
                        title: Text(
                          'Enable Bank Payments',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: getAppColor(Colors.black)),
                        ),
                        trailing: Switch.adaptive(
                            value: enableBankPayment,
                            onChanged: (value) {
                              setState(() {
                                enableBankPayment = !enableBankPayment;
                              });
                            }),
                      ),
                      ListTile(
  title: Text(
    'Settle To Bank Account',
    style: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.bold,
      color: getAppColor(Colors.black),
    ),
  ),
  trailing: Switch.adaptive(
    value: settleToBankAccount,
    onChanged: (value) {
      setState(() {
        settleToBankAccount = value;
        if (value) {
          settleToWalletAccount = false;
        }
      });
    },
  ),
),

                    ListTile(
  title: Text(
    'Settle To Wallet Account',
    style: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.bold,
      color: getAppColor(Colors.black),
    ),
  ),
  trailing: Switch.adaptive(
    value: settleToWalletAccount,
    onChanged: (value) {
      setState(() {
        settleToWalletAccount = value;
        if (value) {
          settleToBankAccount = false;
        }
      });
    },
  ),
),

                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                if (_settingsController.primaryAcct != null)
                  settingContainer(
                      title: 'Settlement Account',
                      widgets: [
                        const SizedBox(
                          height: 5,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              bankNames,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 12, color: kPrimaryColor),
                            ),
                            Text(
                              _settingsController.primaryAcct!.bankName!,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 12, color: getAppColor(Colors.black)),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  accountNo,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 12, color: kPrimaryColor),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _settingsController.primaryAcct!.accountNumber!,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 12, color: getAppColor(Colors.black)),
                                ),
                                Text(
                                  'Primary Account',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 10, color: Colors.green),
                                ),
                              ],
                            ),
                            Text(
                              acctName,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 12, color: kPrimaryColor),
                            ),
                            Text(
                              _settingsController.primaryAcct!.accountName!,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 12, color: getAppColor(Colors.black)),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: BtnElevated(
                                        child: const Text(
                                          'View all accounts',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(fontSize: 11),
                                        ),
                                        onPressed: () {
                                          Get.to(() => const SettlementAccount());
                                        }),
                                  ),
                                  const SizedBox(
                                    width: 30,
                                  ),
                                  Expanded(
                                    child: BtnElevated(
                                        child: const Text(
                                          'Add more banks',
                                          style: TextStyle(fontSize: 11),
                                          textAlign: TextAlign.center,
                                        ),
                                        onPressed: () {
                                          Get.to(() => const CreateNewAccount());
                                        }),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      ],
                      context: context),
                const SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0).copyWith(top: 10, bottom: 10),
                  child: BtnElevated(
                      child: const Text('Save Changes'),
                    onPressed: () {
  if (!_formKey.currentState!.validate()) return;

  // Validate settlement type
  if (!settleToBankAccount && !settleToWalletAccount) {
    showSnackBar(
      content: 'Select a settlement type (Bank or Wallet)',
    );
    return;
  }

  _withdrawController.configurePaymentSetting(
    allowCustomersToCancelSubscriptions: cancelSubscriptions,
    emailCustomerForEveryTransaction: emailCustomer,
    emailMeForEveryTransaction: emailMe,
    enableBankPayments: enableBankPayment,
    enableCardPayments: allowCardPay,
    enablePayAttitudePayments: allowPayAttitude,
    enableUSSDPayments: allowUssdPay,
    enableWalletPayments: allowWalletPay,
    sendNotificationToAllTeamMembers: teamMembers,
    sendNotificationToBusinessEmailAddressOnly: businessEmailAddress,
    sendNotificationToSpecificUsersOnly: specificUsers,
    settleToBankAccount: settleToBankAccount,
    settleToWalletAccount: settleToWalletAccount,
    transactionSettlementOption:
        settleToBankAccount ? 'BANK' : 'WALLET',
  );
}

                      ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget settingContainer({required String title, required List<Widget> widgets, required BuildContext context}) {
    return Material(
      elevation: 1.5,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.only(left: 15, top: 15, bottom: 10, right: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            title,
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: 15, fontWeight: FontWeight.bold, color: getAppColor(Colors.black)),
          ),
          ...widgets
        ]),
      ),
    );
  }
}

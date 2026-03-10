import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/settings/controller/settings_controller.dart';
import 'package:wayaquick/features/settings/model/settlement_account_model.dart';

import '../../../core/network/my_pref.dart';
import '../../../constants/app_styles.dart';
import '../../../constants/dark_mode_helper.dart';

class NotificationSetting extends StatefulWidget {
  const NotificationSetting({super.key});

  @override
  State<NotificationSetting> createState() => _NotificationSettingState();
}

class _NotificationSettingState extends State<NotificationSetting> {
  bool switchValue = false;

  final SettingsController _settingsController = Get.put(SettingsController());

  @override
  void initState() {
    _settingsController.getAllSettlementAccount();
    _settingsController.newSettleList.value = _settingsController.settleAcctList;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final pushNotification = ReadWriteValue('wayaquick_settings_push_notification', false, MyPref.box);
    final smsNotification = ReadWriteValue('wayaquick_sms_push_notification', false, MyPref.box);
    final emailNotification = ReadWriteValue('wayaquick_email_push_notification', false, MyPref.box);
    final productsAndUpdatesNotification =
        ReadWriteValue('wayaquick_productsAndUpdates_push_notification', false, MyPref.box);

    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Notifications',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
          ),
          foregroundColor: getAppColor(Colors.white),
          backgroundColor: Theme.of(context).primaryColor,
          elevation: 0,
        ),
        body: Column(
          children: [
            SizedBox(height: Get.height * 0.02),
            _SwitchButton(
              text: "Push Notifications",
              value: pushNotification.val,
              onChanged: (val, onChanged) async {
                await Future.delayed(const Duration(milliseconds: 500));
                pushNotification.val = val;
                if (onChanged != null) {
                  onChanged(pushNotification.val);
                }
              },
            ),
            SizedBox(height: Get.height * 0.02),
            _SwitchButton(
              text: "SMS Notifications",
              value: smsNotification.val,
              onChanged: (val, onChanged) async {
                await Future.delayed(const Duration(milliseconds: 500));
                smsNotification.val = val;
                if (onChanged != null) {
                  onChanged(smsNotification.val);
                }
              },
            ),
            SizedBox(height: Get.height * 0.02),
            _SwitchButton(
              text: "Email Notifications",
              value: emailNotification.val,
              onChanged: (val, onChanged) async {
                await Future.delayed(const Duration(milliseconds: 500));
                emailNotification.val = val;
                if (onChanged != null) {
                  onChanged(emailNotification.val);
                }
              },
            ),
            SizedBox(height: Get.height * 0.02),
            _SwitchButton(
              text: "Product and Update Notifications",
              value: productsAndUpdatesNotification.val,
              onChanged: (val, onChanged) async {
                await Future.delayed(const Duration(milliseconds: 500));
                productsAndUpdatesNotification.val = val;
                if (onChanged != null) {
                  onChanged(productsAndUpdatesNotification.val);
                }
              },
            ),
            SizedBox(height: Get.height * 0.02),
          ],
        ));
  }

  Widget accountContainer(SettlementAccountModel model) {
    return Card(
      elevation: 10,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              bankNames,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 12, color: kPrimaryColor),
            ),
            Text(
              model.bankName!,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 14, color: getAppColor(Colors.black)),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  accountNo,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 12, color: kPrimaryColor),
                ),
                Switch(
                    activeColor: getAppColor(AppColors.primary),
                    value: switchValue,
                    onChanged: (value) {
                      setState(() {
                        switchValue = !switchValue;
                      });
                    })
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  model.accountNumber!,
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(fontSize: 14, color: getAppColor(Colors.black)),
                ),
                Text(
                  makePrimary,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            Text(
              acctName,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 12, color: kPrimaryColor),
            ),
            Text(
              model.accountName!,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 14, color: getAppColor(Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwitchButton extends StatefulWidget {
  final String text;
  final bool value;
  final String? subtitle;
  final Function(bool, Function(bool)?)? onChanged;
  const _SwitchButton({required this.text, this.value = false, this.subtitle, Key? key, this.onChanged})
      : super(key: key);

  @override
  State<_SwitchButton> createState() => _SwitchButtonState();
}

class _SwitchButtonState extends State<_SwitchButton> {
  bool value = false;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: Get.width * 0.025, right: Get.width * 0.025),
      child: InkWell(
        onTap: () async {
          callback(bool val) async {
            await Future.delayed(const Duration(milliseconds: 500));
            setState(() {
              value = val;
            });
          }

          setState(() {
            loading = true;
          });

          if (widget.onChanged != null) {
            await widget.onChanged!(!value, callback);
          }

          setState(() {
            loading = false;
          });
        },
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
                      height: Get.height * 0.02,
                    ),
                    Text(
                      widget.text,
                      maxLines: 1,
                      overflow: TextOverflow.clip,
                      style: AppTextStyle.headline4.copyWith(
                          color: getAppColor(Colors.black), fontSize: Get.width * 0.04, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(
                      height: Get.height * 0.02,
                    ),
                    if (widget.subtitle != null)
                      Text(
                        widget.subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.clip,
                        style: AppTextStyle.headline4.copyWith(
                            color: value ? getAppColor(Colors.black) : getAppColor(Colors.black).withOpacity(.5)),
                      ),
                    if (widget.subtitle != null)
                      SizedBox(
                        height: Get.height * 0.01,
                      ),
                  ]),
                ),
              ),
              Stack(
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (Widget child, Animation<double> animation) {
                      return ScaleTransition(scale: animation, child: child);
                    },
                    child: loading
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 20),
                              child: SizedBox(
                                width: Get.width * 0.05,
                                height: Get.width * 0.05,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(getAppColor(AppColors.primary)),
                                ),
                              ),
                            ),
                          )
                        : Switch(
                            value: value,
                            onChanged: (v) async {
                              callback(bool val) async {
                                await Future.delayed(const Duration(milliseconds: 500));
                                setState(() {
                                  value = val;
                                });
                              }

                              setState(() {
                                loading = true;
                              });

                              if (widget.onChanged != null) {
                                await widget.onChanged!(v, callback);
                              }

                              setState(() {
                                loading = false;
                              });
                            },
                            activeTrackColor: AppColors.primary.withOpacity(0.5),
                            activeColor: AppColors.primary,
                            inactiveTrackColor: getAppColor(Colors.grey).withOpacity(0.5),
                            inactiveThumbColor: getAppColor(Colors.grey),
                          ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

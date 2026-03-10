import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/constants/dark_mode_helper.dart';
import 'package:wayaquick/features/settings/controller/settings_controller.dart';
import 'package:wayaquick/features/settings/controller/withdrawal_controller.dart';
import 'package:wayaquick/features/settings/model/settlement_account_model.dart';

class SettlementTypePaymentPage extends StatefulWidget {
  const SettlementTypePaymentPage({super.key});

  @override
  State<SettlementTypePaymentPage> createState() => _SettlementTypePaymentPageState();
}

class _SettlementTypePaymentPageState extends State<SettlementTypePaymentPage> {
  final _withdrawController = Get.put<WithdrawalController>(WithdrawalController());
  final _settingsController = Get.put(SettingsController());
  bool _instantDropdownVisible = false;
  bool _othersDropdownVisible = false;
  bool _scheduleVisible = false;
  bool _textFieldVisible = false;
  int _radioValue = -1;
  SettlementAccountModel? selectedValue;

  String? selectedStatus;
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
          body: settingContainer(title: 'Settlement Type', context: context, widgets: [
            Column(
              children: [
                RadioListTile(
                    title: const Text(
                      'Instant',
                      style: TextStyle(fontSize: 14),
                    ),
                    value: 0,
                    groupValue: _radioValue,
                    onChanged: _handleRadioValueChange),
                _instantDropdownVisible
                    ? Container(
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: const Center(
                          child: Padding(
                            padding: EdgeInsets.only(left: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('WAYA MICROFINANCE BANK'),
                              ],
                            ),
                          ),
                        ),
                      )
                    : Container(),
                const SizedBox(
                  height: 10,
                ),
                RadioListTile(
                    title: const Text(
                      'Others',
                      style: TextStyle(fontSize: 14),
                    ),
                    value: 1,
                    groupValue: _radioValue,
                    onChanged: _handleRadioValueChange),
                _othersDropdownVisible
                    ? DropdownButtonFormField2(
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: const BorderSide(
                              color: Color.fromRGBO(130, 130, 130, 1),
                              width: 0.5,
                            ),
                          ),
                        ),
                        isExpanded: true,
                        hint: const Text(
                          'Select Bank',
                          style: TextStyle(fontSize: 14),
                        ),
                        items: _settingsController.accountList
                            .map((item) => DropdownMenuItem<SettlementAccountModel>(
                                  value: item,
                                  child: Text(
                                    "${item.accountName!} - ${item.accountNumber!} - ${item.bankName!}",
                                    style: const TextStyle(
                                      fontSize: 14,
                                    ),
                                  ),
                                ))
                            .toList(),
                        validator: (value) {
                          if (value == null) {
                            return 'Please select a bank';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          selectedValue = value as SettlementAccountModel;
                        },
                        onSaved: (value) {
                          selectedValue = value as SettlementAccountModel;
                        },
                      )
                    : Container(),
                const SizedBox(
                  height: 15,
                ),
                _textFieldVisible ? fieldLabel('Settlement Schedule', false) : Container(),
                _scheduleVisible
                    ? DropdownButtonFormField2(
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: const BorderSide(
                              color: Color.fromRGBO(130, 130, 130, 1),
                              width: 0.5,
                            ),
                          ),
                        ),
                        isExpanded: true,
                        hint: const Text(
                          'Select when to be settled',
                          style: TextStyle(fontSize: 14),
                        ),
                        items: settlementSchedule
                            .map((item) => DropdownMenuItem<String>(
                                  value: item,
                                  child: Text(
                                    item,
                                    style: const TextStyle(
                                      fontSize: 14,
                                    ),
                                  ),
                                ))
                            .toList(),
                        validator: (value) {
                          if (value == null) {
                            return 'Please select schedule';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          selectedStatus = value.toString();
                        },
                        onSaved: (value) {
                          selectedStatus = value.toString();
                        },
                      )
                    : Container(),
                const SizedBox(
                  height: 15,
                ),
              ],
            ),
            BtnElevated(
                child: const Text('Save Changes'),
                onPressed: () {
                  _withdrawController.changeSettlementAcc(
                    bankDetailId: selectedValue!.id.toString(),
                    settlementTime: selectedStatus != 'WEEKLY' ? 'WEEKLY' : 'DAILY',
                    settlementType: _radioValue == 0 ? 'INSTANT' : 'TPLUS1',
                  );
                })
          ]),
        ),
      );
    });
  }

  void _handleRadioValueChange(int? value) {
    setState(() {
      _radioValue = value ?? -1;
      if (_radioValue == 0) {
        _instantDropdownVisible = true;
        _othersDropdownVisible = false;
        _scheduleVisible = false;
        _textFieldVisible = false;
      } else if (_radioValue == 1) {
        _instantDropdownVisible = false;
        _othersDropdownVisible = true;
        _scheduleVisible = true;
        _textFieldVisible = true;
      }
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

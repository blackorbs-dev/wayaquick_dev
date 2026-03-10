import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/settings/controller/settings_controller.dart';
import 'package:wayaquick/features/settings/model/settlement_account_model.dart';
import 'package:wayaquick/features/settings/views/create_new_account.dart';

import '../../../constants/dark_mode_helper.dart';

class SettlementAccount extends StatefulWidget {
  const SettlementAccount({super.key});

  @override
  State<SettlementAccount> createState() => _SettlementAccountState();
}

class _SettlementAccountState extends State<SettlementAccount> {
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
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Settings',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
          ),
          foregroundColor: getAppColor(Colors.white),
          backgroundColor: Theme.of(context).primaryColor,
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(image: AssetImage('assets/images/backgroundsettings.png'), fit: BoxFit.fill),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 15,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'SETTLEMENT ACCOUNT',
                              style: TextStyle(fontSize: 14),
                            ),
                            SizedBox(
                                width: Get.width * 0.25,
                                child: BtnElevated(
                                  child: const Text(
                                    'Add banks',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: 11),
                                  ),
                                  onPressed: () {
                                    //Navigator.pop(context);
                                    Get.to(() => const CreateNewAccount());
                                  },
                                  btnRadius: 5,
                                  btnHeight: 30,
                                )),
                          ],
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          child: Expanded(
                            child: Obx(() {
                              if (_settingsController.isListLoading.value) {
                                return const Center(child: CircularProgressIndicator());
                              } else if (_settingsController.errorMessage.isNotEmpty) {
                                return const Center(child: Text('An error occurred'));
                              } else if (_settingsController.settleAcctList.isEmpty) {
                                return Center(
                                  child: Text(
                                    'No Settlement Account yet',
                                    style: TextStyle(color: getAppColor(Colors.black)),
                                  ),
                                );
                              } else if (_settingsController.newSettleList.isEmpty) {
                                return Center(
                                  child: Text(
                                    'No record found',
                                    style: TextStyle(color: getAppColor(Colors.black)),
                                  ),
                                );
                              } else {
                                return ListView.builder(
                                  itemCount: _settingsController.newSettleList.length,
                                  itemBuilder: ((context, index) {
                                    SettlementAccountModel model = _settingsController.newSettleList[index];
                                    return accountContainer(model);
                                  }),
                                );
                              }
                            }),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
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

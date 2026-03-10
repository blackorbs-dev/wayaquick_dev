import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/auth/views/create_pin/create_pin.dart';
import 'package:wayaquick/features/auth/views/create_pin/forgot_pin.dart';
import 'package:wayaquick/features/settings/controller/settings_controller.dart';
import 'package:wayaquick/features/settings/controller/withdrawal_controller.dart';
import 'package:wayaquick/features/settings/model/settlement_account_model.dart';
import 'package:wayaquick/features/settlements/model/settlement_model.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';

import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class WithdrawalScreen extends StatefulWidget {
  const WithdrawalScreen({Key? key, this.model}) : super(key: key);

  final SettlementModel? model;

  @override
  State<WithdrawalScreen> createState() => _WithdrawalScreenState();
}

class _WithdrawalScreenState extends State<WithdrawalScreen> {
  SettlementAccountModel? selectedValue;

  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _withdrawalAmount = TextEditingController();
  String? _withdrawFromAccount;

  final _formKey = GlobalKey<FormState>();
  final controller = Get.put(SettingsController());

  final _transactionController = Get.find<TransactionController>();
  final _withdrawalController = Get.put(WithdrawalController());

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      controller.getAllSettlementAccount();
      _transactionController.getWalletRecord();
    });
  }

  @override
  Widget build(BuildContext context) {
    print(controller.accountList.length);
    return GetBuilder<TransactionController>(
        id: 'SettlementPage',
        builder: (homeController) {
          return Obx(
            () => BlurryModalProgressHUD(
              inAsyncCall: _withdrawalController.isLoading2.value,
              child: Scaffold(
                appBar: AppBar(
                  centerTitle: true,
                  foregroundColor: getAppColor(Colors.white),
                  backgroundColor: primaryColor,
                  title: Text(
                    'Withdraw Payment to Bank',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
                  ),
                  elevation: 1,
                ),
                body: SafeArea(
                  child: ListView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              const Text(
                                'Balance',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Container(
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.grey[300]!),
                                ),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(_transactionController.walletBalance == null
                                            ? 'NGN O'
                                            : 'NGN ${_transactionController.walletBalance.toString()}'),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              const Text(
                                'Amount to withdraw',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                              LabelTextFormField(
                                controller: _withdrawalAmount,
                                hintText: '#2,000',
                                labelstyle: const TextStyle(fontWeight: FontWeight.w600),
                                validator: (value) {
                                  if (value == '') {
                                    return 'Amount is required!';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              const Text(
                                'Select preferred account to withdraw to',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              //fieldLabel('Select preferred account to withdraw to', false),
                              const SizedBox(
                                height: 5,
                              ),
                              DropdownButtonFormField2(
                                decoration: InputDecoration(
                                  isDense: true,
                                  contentPadding: const EdgeInsets.all(12),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5),
                                    borderSide: const BorderSide(
                                      color: Color.fromRGBO(130, 130, 130, 1),
                                      width: 0.5,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(5),
                                    borderSide: const BorderSide(
                                      color: Color.fromRGBO(130, 130, 130, 1),
                                      width: 0.5,
                                    ),
                                  ),
                                ),
                                isExpanded: true,
                                hint: Text(
                                  'Select your bank provider',
                                  style: TextStyle(color: brandColorDark),
                                ),
                                /*  icon: Icon(
                                    Icons.arrow_drop_down,
                                    color: getAppColor(Colors.black45),
                                  ),
                                  iconSize: 30,
                                  buttonHeight: 50,
                                  buttonPadding:
                                  const EdgeInsets.only(left: 20, right: 10),
                                  dropdownDecoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                  ), */
                                items: controller.accountList
                                    .map((item) => DropdownMenuItem<SettlementAccountModel>(
                                          value: item,
                                          child: Text(
                                            "${item.accountName!} - ${item.accountNumber!} - ${item.bankName!}",
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ))
                                    .toList(),
                                validator: (value) {
                                  if (value == null) {
                                    return 'Please select account to withdraw to';
                                  }
                                  return null;
                                },
                                onChanged: (value) {
                                  selectedValue = value as SettlementAccountModel;
                                },
                                onSaved: (value) {
                                  selectedValue = value as SettlementAccountModel;
                                },
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              const Text(
                                'Enter Transaction PIN',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              // fieldLabel('Enter Transaction PIN', false),
                              const SizedBox(
                                height: 4,
                              ),
                              CustomOtpField(pinController: _pinController, radius: 0, obscureText: true, length: 4),
                              const SizedBox(
                                height: 40,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(() => const CreateTransactionPin(
                                            fromSetting: true,
                                          ));
                                    },
                                    child: const Text(
                                      'Don\'t have a PIN? Create Now',
                                      style: TextStyle(color: kPrimaryColor),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(() => const ForgotPin(
                                            fromSetting: true,
                                          ));
                                    },
                                    child: const Text(
                                      'Forget PIN',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              BtnElevated(
                                  child: const Text('Withdraw'),
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      _withdrawalController.makeWithdrawal(
                                          selectedValue!.accountName!,
                                          selectedValue!.accountNumber!,
                                          selectedValue!.bankCode!,
                                          selectedValue!.bankName!,
                                          selectedValue!.merchantId!,
                                          _withdrawalAmount.text,
                                          _pinController.text);
                                    }
                                  })
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }
}

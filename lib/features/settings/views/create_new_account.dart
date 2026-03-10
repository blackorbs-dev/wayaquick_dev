import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/settings/controller/withdrawal_controller.dart';
import 'package:wayaquick/features/settings/model/bank_list_model.dart';
import 'package:wayaquick/features/settings/model/saved_banks_model.dart';
import 'package:wayaquick/features/settings/views/settings.dart';

import '../../../constants/dark_mode_helper.dart';

class CreateNewAccount extends StatefulWidget {
  const CreateNewAccount({Key? key, this.model}) : super(key: key);

  final SavedBanksModel? model;

  @override
  State<CreateNewAccount> createState() => _CreateNewAccountState();
}

class _CreateNewAccountState extends State<CreateNewAccount> {
  final TextEditingController _accNameController = TextEditingController();
  final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController _accNumberController = TextEditingController();
  final _withdrawController = Get.put(WithdrawalController());
  GetBanksListModel? _selectedBank;
  bool saveAsDefault = false;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    fromsavedbankList();
    super.initState();
  }

  void fromsavedbankList() {
    if (widget.model != null) {
      _accNameController.text = widget.model!.accountName;
      _accNumberController.text = widget.model!.accountNumber;

      _selectedBank = GetBanksListModel(code: widget.model!.bankCode, name: widget.model!.bankName);
      _withdrawController.listOfBanks.add(_selectedBank!);
      _bankNameController.text = widget.model!.bankName;
    } else {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _withdrawController.getBanksList();
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Obx(() => BlurryModalProgressHUD(
          inAsyncCall: _withdrawController.isLoading.value || _withdrawController.isLoading2.value,
          child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              foregroundColor: getAppColor(Colors.white),
              backgroundColor: primaryColor,
              title: Text(
                'Add Bank Account',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
              ),
              elevation: 1,
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      child: Column(
                        children: [
                          Form(
                            key: _formKey,
                            child: Flexible(
                              child: ListView(
                                children: [
                                  const SizedBox(
                                    height: 40,
                                  ),
                                  const Text(
                                    'Select Bank',
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  //fieldLabel('Select Bank', false),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  getDropDown(context),
                                  /*     DropdownButtonFormField2(
                                    decoration: InputDecoration(
                                      isDense: true,
                                      contentPadding: const EdgeInsets.all(12),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(5),
                                        borderSide: const BorderSide(
                                          color:
                                              Color.fromRGBO(130, 130, 130, 1),
                                          width: 0.5,
                                        ),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(5),
                                        borderSide: const BorderSide(
                                          color:
                                              Color.fromRGBO(130, 130, 130, 1),
                                          width: 0.5,
                                        ),
                                      ),
                                    ),
                                    isExpanded: true,
                                    hint: const Text(
                                      'Select Bank',
                                      //style: TextStyle(color: brandColorDark),
                                    ),
                                    /*  icon: Icon(
                                           Icons.arrow_drop_down,
                                           color: getAppColor(Colors.black45),
                                         ),
                                         iconSize: 30,
                                         //style: TextStyle(color: brandColorDark),
                                         buttonHeight: 50,
                                         buttonPadding:
                                         const EdgeInsets.only(left: 20, right: 10),
                                         dropdownDecoration: BoxDecoration(
                                           borderRadius: BorderRadius.circular(15),
                                         ), */
                                    items: _withdrawController.listOfBanks
                                        .map(
                                            (item) => DropdownMenuItem<dynamic>(
                                                  value: item,
                                                  child: Text(
                                                    item.bankName!,
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ))
                                        .toList(),
                                    onChanged: (value) {
                                      _selectedBank = value;
                                      if (_accNumberController.text.length ==
                                          10) {
                                        _withdrawController.verifyAccountNumber(
                                            _accNumberController.text,
                                            _selectedBank!.bankCode!,
                                            onSuccess);
                                      }
                                    },
                                    validator: (value) {
                                      if (value == null) {
                                        return 'Please select a bank!';
                                      }
                                      return null;
                                    },
                                    onSaved: (value) {},
                                  ),
                                  */

                                  if (widget.model != null)
                                    LabelTextFormField(
                                      readOnly: true,
                                      hintText: 'Bank Name',
                                      noBorder: true,
                                      controller: _bankNameController,
                                      validator: (value) {
                                        if (value != '') {
                                          return null;
                                        } else {
                                          return "Bank cannot be empty";
                                        }
                                      },
                                      onChanged: (value) {},
                                    ),
                                  const SizedBox(
                                    height: 40,
                                  ),
                                  LabelTextFormField(
                                    hintText: 'Account Number',
                                    maxLength: 10,
                                    labelText: 'Account Number',
                                    controller: _accNumberController,
                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    validator: (value) {
                                      if (value != '') {
                                        return null;
                                      } else {
                                        return "Account Number cannot be empty";
                                      }
                                    },
                                    onChanged: (value) {
                                      if (_accNumberController.text.length == 10 && _selectedBank != null) {
                                        _withdrawController.verifyAccountNumber(
                                            _accNumberController.text, _selectedBank!.code!, onSuccess);
                                      }
                                    },
                                  ),
                                  if (_withdrawController.nameOnBankAccount != null || widget.model != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 3, bottom: 8),
                                      child: LabelTextFormField(
                                        readOnly: true,
                                        hintText: 'Account Name',
                                        labelText: 'Account Name',
                                        controller: _accNameController,
                                        keyboardType: TextInputType.name,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly,
                                        ],
                                        validator: (value) {
                                          if (value != '') {
                                            return null;
                                          } else {
                                            return "Account Number not yet verified";
                                          }
                                        },
                                        onChanged: (value) {},
                                      ),
                                    ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text('Set Account as default'),
                                      Switch(
                                          activeColor: primaryColor,
                                          value: saveAsDefault,
                                          onChanged: (value) {
                                            setState(() {
                                              saveAsDefault = !saveAsDefault;
                                            });
                                          })
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 30,
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: BtnElevated(
                                            child: const Text(
                                              'Cancel',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(fontSize: 11),
                                            ),
                                            onPressed: () {
                                              Navigator.pop(context);
                                              Get.to(() => const Settings());
                                            }),
                                      ),
                                      const SizedBox(
                                        width: 70,
                                      ),
                                      Expanded(
                                        child: BtnElevated(
                                            child: const Text(
                                              'Add Bank Account',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(fontSize: 11),
                                            ),
                                            onPressed: () {
                                              Navigator.pop(context);
                                              if (_formKey.currentState!.validate()) {
                                                _withdrawController.createNewAccount(
                                                    _accNameController.text,
                                                    _accNumberController.text,
                                                    _selectedBank!.code!,
                                                    _selectedBank!.name!);
                                              }
                                              //Get.to(() => const CreateWallet());
                                            }),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  Widget getDropDown(BuildContext context) {
    return DropdownSearch<String>(
      // key: dropDownKey,
      selectedItem: _selectedBank?.name ?? "",
      items: (filter, infiniteScrollProps) => _withdrawController.listOfBanksString,
      onChanged: (value) {
        _selectedBank = _withdrawController.listOfBanks.firstWhere((element) => element.name == value!);
        //  _selectedBank = value;
        if (_accNumberController.text.length == 10) {
          _withdrawController.verifyAccountNumber(_accNumberController.text, _selectedBank!.code!, onSuccess);
        }
      },
      decoratorProps: DropDownDecoratorProps(
        decoration: InputDecoration(
          isDense: true,
          hintText: 'Select Bank',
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
      ),
      popupProps: const PopupProps.menu(showSearchBox: true, fit: FlexFit.loose, constraints: BoxConstraints()),
    );
  }

  void onSuccess() {
    setState(() {
      _accNameController.text = _withdrawController.nameOnBankAccount!;
    });
  }
}

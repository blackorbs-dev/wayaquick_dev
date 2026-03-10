import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/elevated_btn.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/settlements/controller/settlement_controller.dart';
import 'package:wayaquick/features/settlements/model/settlement_model.dart';
import 'package:wayaquick/features/settlements/views/settlements_details.dart';
import 'package:wayaquick/features/settlements/views/withdrawal.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';

import '../../../constants/dark_mode_helper.dart';

class Settlements extends StatefulWidget {
  const Settlements({Key? key}) : super(key: key);

  @override
  State<Settlements> createState() => _SettlementsState();
}

class _SettlementsState extends State<Settlements> {
  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color.fromRGBO(130, 130, 130, 1),
          width: 0,
        ),
      );

  final SettlementController _settlementController = Get.put(SettlementController());

  final TextEditingController _dateController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String selectedValue = "";
  final controller = Get.find<TransactionController>();

  void searchSettlement(String value) {
    if (value.isEmpty) {
      _settlementController.newList.value = _settlementController.settleList;
    } else {
      _settlementController.newList.value = _settlementController.settleList
          .where((element) => element.settlementReferenceId!.contains(value.numericOnly()))
          .toList();
    }
  }

  void filterAllSettlements(String value) {
    _settlementController.newList.value = _settlementController.settleList
        .where((element) =>
            element.settlementStatus! == value ||
            getStrDate(DateTime.parse(element.dateCreated!), pattern: "yyyy-MM-dd") == value)
        .toList();
  }

  void filterSettlementsByDateAndStatus(String status, String date) {
    _settlementController.newList.value = _settlementController.settleList
        .where((element) =>
            element.settlementStatus! == status ||
            getStrDate(DateTime.parse(element.dateCreated!), pattern: "yyyy-MM-dd") == date)
        .toList();
  }

  @override
  void initState() {
    super.initState();
    controller.getWalletRecord();
    controller.getWithdrawalRecord();
    _settlementController.getAllTransaction();
    _settlementController.newList.value = _settlementController.settleList;
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return GetBuilder<TransactionController>(
        id: 'SettlementPage',
        builder: (homeController) {
          return Scaffold(
            backgroundColor: Theme.of(context).primaryColor,
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                'Settlements',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
              ),
              foregroundColor: getAppColor(Colors.white),
              backgroundColor: Theme.of(context).primaryColor,
              elevation: 0,
              actions: [
                GestureDetector(
                    onTap: showFilterBtmsheet,
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.filter_alt),
                    ))
              ],
            ),
            body: Column(
              children: [
                const SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    // height: 100,
                    decoration: BoxDecoration(
                      color: getAppColor(Colors.white),
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Current Balance',
                                  style: TextStyle(color: kPrimaryColor),
                                ),
                                Text(
                                  controller.walletBalance == null
                                      ? 'NGN 0'
                                      : 'NGN ${controller.walletBalance.toString()}',
                                  style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                            const Icon(Icons.history)
                          ],
                        ),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Total Withdrawal',
                                  style: TextStyle(color: kPrimaryColor),
                                ),
                                Text(
                                  controller.totalWithdrawal == null
                                      ? 'NGN 0'
                                      : 'NGN ${controller.totalWithdrawal.toString()}',
                                  style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                            const SizedBox(),
                            SizedBox(
                                width: Get.width * 0.27,
                                child: BtnElevated(
                                  child: const Text(
                                    'Withdraw',
                                    style: TextStyle(fontSize: 11),
                                    textAlign: TextAlign.center,
                                  ),
                                  onPressed: () {
                                    //Navigator.pop(context);
                                    Get.to(() => const WithdrawalScreen());
                                  },
                                  btnRadius: 20,
                                  btnHeight: 24.h,
                                ))
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    child: TextField(
                      onChanged: searchSettlement,
                      decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 14,
                          ),
                          border: _border,
                          focusedBorder: _border,
                          enabledBorder: _border,
                          disabledBorder: _border,
                          filled: true,
                          hintStyle: TextStyle(color: Colors.grey[600]),
                          hintText: "Type in your Reference id",
                          fillColor: getAppColor(Colors.white70)),
                    )),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    decoration: BoxDecoration(
                      color: getAppColor(Colors.white),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Settlements',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontSize: 20,
                              ),
                        ),
                        Container(
                          width: 30,
                          color: kPrimaryColor,
                          height: 3,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Divider(),
                        Expanded(
                          child: Obx(() {
                            if (_settlementController.isListLoading.value) {
                              return const Center(child: CircularProgressIndicator());
                            } else if (_settlementController.errorMessage.isNotEmpty) {
                              return const Center(child: Text('An error occurred'));
                            } else if (_settlementController.settleList.isEmpty) {
                              return Center(
                                child: Text(
                                  'No Settlement record yet',
                                  style: TextStyle(color: getAppColor(Colors.black)),
                                ),
                              );
                            } else if (_settlementController.newList.isEmpty) {
                              return Center(
                                child: Text(
                                  'No Records found',
                                  style: TextStyle(color: getAppColor(Colors.black)),
                                ),
                              );
                            } else {
                              return ListView.separated(
                                separatorBuilder: (context, index) {
                                  return const Divider();
                                },
                                itemCount: _settlementController.newList.length,
                                itemBuilder: ((context, index) {
                                  SettlementModel _model = _settlementController.newList[index];
                                  return activityTile(_model);
                                }),
                              );
                            }
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        });
  }

  Widget activityTile(SettlementModel _model) {
    return GestureDetector(
      onTap: () {
        Get.to(() => SettlementsDetails(model: _model));
      },
      child: ListTile(
        minLeadingWidth: 10,
        visualDensity: const VisualDensity(vertical: -3),
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0),
          child: Container(
            height: 10,
            width: 10,
            decoration: BoxDecoration(
              color: getSettlementColor(_model.settlementStatus!),
              shape: BoxShape.circle,
            ),
          ),
        ),
        title: Text(
          'NGN ${_model.settlementNetAmount!.toString()}',
          style: _textStyle(),
        ),
        subtitle: Text(_model.settlementBeneficiaryAccount!, style: _textStyle(color: AppColors.grayColor)),
        trailing: Text(
          getStrDate(DateTime.parse(_model.dateCreated!), pattern: "yyyy-MM-dd") ?? '',
          style: _textStyle(fontsize: 10, color: AppColors.grayColor),
        ),
      ),
    );
  }

  TextStyle? _textStyle({double fontsize = 15, Color color = Colors.black}) {
    return Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: color,
          fontSize: fontsize,
        );
  }

  void showFilterBtmsheet() {
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        builder: (builder) {
          return IntrinsicHeight(child: filterSettlements());
        });
  }

  Widget filterSettlements() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Filter',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: Get.textScaleFactor * 16,
                        ),
                  ),
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.cancel))
                ],
              ),
              const SizedBox(
                height: 10,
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
                hint: const Text(
                  'Select Status',
                  style: TextStyle(fontSize: 14),
                ),
                /*   icon: Icon(
                  Icons.arrow_drop_down,
                  color: getAppColor(Colors.black45),
                ),
                iconSize: 30,
                buttonHeight: 50,
                buttonPadding: const EdgeInsets.only(left: 20, right: 10),
                dropdownDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ), */
                items: settlementStatusType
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
                    return 'Please select status';
                  }
                  return null;
                },
                onChanged: (value) {
                  selectedValue = value.toString();
                },
                onSaved: (value) {
                  selectedValue = value.toString();
                },
              ),
              const SizedBox(
                height: 10,
              ),
              LabelTextFormField(
                readOnly: true,
                labelText: 'Date Range',
                hintText: 'yyyy-MM-dd',
                controller: _dateController,
                suffixIcon: const Icon(Icons.calendar_month),
                validator: (value) {
                  if (value != '') {
                    return null;
                  } else {
                    return "Field cannot be empty";
                  }
                },
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            textTheme: const TextTheme(
                              bodyLarge: TextStyle(fontSize: 10.0),
                              //bodyText2: TextStyle(fontSize: 8.0),
                            ),
                            colorScheme: ColorScheme.light(
                              primary: primaryColor, // header background color
                              onPrimary: getAppColor(Colors.black), // header text color
                              onSurface: getAppColor(Colors.black), // body text color
                            ),
                            textButtonTheme: TextButtonThemeData(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.red, // button text color
                              ),
                            ),
                          ),
                          child: child!,
                        );
                      },
                      context: context,
                      initialEntryMode: DatePickerEntryMode.calendarOnly,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2000), //DateTime.now() - not to allow to choose before today.
                      lastDate: DateTime.now());

                  if (pickedDate != null) {
                    print(pickedDate); //pickedDate output format => 2021-03-10 00:00:00.000
                    String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
                    print(formattedDate);

                    setState(() {
                      _dateController.text = formattedDate; //set output date to TextField value.
                    });
                  } else {
                    print("Date is not selected");
                  }
                },
              ),
              const SizedBox(
                height: 10,
              ),
              SizedBox(
                  width: double.infinity,
                  child: Flatbutton(
                    text: 'Filter Settlements',
                    onpressed: () {
                      if (_formKey.currentState!.validate()) {
                        filterSettlementsByDateAndStatus(selectedValue, _dateController.text);
                      } else if (_dateController.text.isNotEmpty) {
                        filterAllSettlements(_dateController.text);
                      } else if (selectedValue.isNotEmpty) {
                        filterAllSettlements(selectedValue);
                      } else {
                        // Navigator.pop(context);
                      }
                      Navigator.pop(context);
                    },
                    radius: 0,
                  )),
              SizedBox(
                  width: double.infinity,
                  child: Flatbutton(
                    text: 'Cancel filter',
                    onpressed: () {
                      _settlementController.newList.value = _settlementController.settleList;
                      selectedValue = '';
                      _dateController.text = "";
                      Navigator.pop(context);
                    },
                    radius: 0,
                  ))
            ],
          ),
        ),
      ),
    );
  }
}

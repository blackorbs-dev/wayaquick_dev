import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';
import 'package:wayaquick/features/transaction/model/withdrawal_model.dart';
import 'package:wayaquick/features/transaction/views/withdrawal_details.dart';

import '../../../core/widgets/textform_field.dart';
import '../../../constants/dark_mode_helper.dart';

class WithdrawalHistory extends StatefulWidget {
  const WithdrawalHistory({Key? key}) : super(key: key);

  @override
  State<WithdrawalHistory> createState() => _WithdrawalHistoryState();
}

class _WithdrawalHistoryState extends State<WithdrawalHistory> {
  final TextEditingController _dateController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String selectedType = "";

  final controller = Get.find<TransactionController>();

  void searchWithdrawalHistory(String value) {
    if (value.isEmpty) {
      controller.newWithdrawalList.value = controller.withdrawalList;
    } else {
      controller.newWithdrawalList.value =
          controller.withdrawalList.where((element) => element.refNo!.contains(value.numericOnly())).toList();
    }
  }

  void filterAllWithdrawal(String value) {
    controller.newWithdrawalList.value = controller.withdrawalList
        .where((element) =>
            element.paymentType! == value ||
            getStrDate(DateTime.parse(element.createdDate!), pattern: "yyyy-MM-dd") == value)
        .toList();
  }

  void filterWithdrawalByDateAndType(String type, String date) {
    controller.newWithdrawalList.value = controller.withdrawalList
        .where((element) =>
            element.paymentType! == type ||
            getStrDate(DateTime.parse(element.createdDate!), pattern: "yyyy-MM-dd") == date)
        .toList();
  }

  @override
  void initState() {
    super.initState();
    controller.getWalletRecord();
    controller.getWithdrawalRecord();
    controller.getAllWithdrawal();
    controller.newWithdrawalList.value = controller.withdrawalList;
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TransactionController>(
        id: 'SettlementPage',
        builder: (homeController) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: const Text('Withdrawal History'),
              foregroundColor: getAppColor(Colors.white),
              backgroundColor: kPrimaryColor,
              elevation: 0.5,
            ),
            //backgroundColor: getAppColor(Colors.white),
            body: Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                      color: Color.fromRGBO(242, 242, 242, 1), borderRadius: BorderRadius.all(Radius.circular(15))),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              height: 80,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15), color: getAppColor(Colors.white)),
                              child: Center(
                                child: Text(
                                  'Current Balance',
                                  style: Get.theme.textTheme.headlineMedium?.copyWith(color: getAppColor(Colors.black)),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Text(
                              controller.walletBalance == null ? 'NGN 0' : 'NGN ${controller.walletBalance.toString()}',
                              style: Get.theme.textTheme.displayMedium?.copyWith(color: getAppColor(Colors.black)),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              height: 80,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15), color: getAppColor(Colors.white)),
                              child: Center(
                                  child: Text(
                                'Total Withdrawal',
                                style:
                                    Get.theme.textTheme.headlineMedium?.copyWith(color: getAppColor(AppColors.primary)),
                              )),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Text(
                              controller.totalWithdrawal == null
                                  ? 'NGN 0'
                                  : 'NGN ${controller.totalWithdrawal.toString()}',
                              style: Get.theme.textTheme.displayMedium?.copyWith(color: getAppColor(AppColors.primary)),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Flexible(
                  child: Column(
                    children: [
                      Text(
                        'Withdrawal History',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      searchWithdrawal(),
                      const SizedBox(
                        height: 10,
                      ),
                      Expanded(
                        child: Obx(() {
                          if (controller.isListLoading.value) {
                            return const Center(child: CircularProgressIndicator());
                          } else if (controller.errorMessage.isNotEmpty) {
                            return const Center(child: Text('An error occurred'));
                          } else if (controller.withdrawalList.isEmpty) {
                            return Center(
                              child: Text(
                                'No Withdrawal record yet',
                                style: TextStyle(color: getAppColor(Colors.black)),
                              ),
                            );
                          } else if (controller.newWithdrawalList.isEmpty) {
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
                              itemCount: controller.newWithdrawalList.length,
                              itemBuilder: ((context, index) {
                                WithdrawalModel _model = controller.newWithdrawalList[index];
                                return withdrawalHistoryTile(_model);
                              }),
                            );
                          }
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }

  Widget searchWithdrawal() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 15.0,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: LabelTextFormField(
              hintText: 'Search by Reference ID',
              suffixIcon: const Icon(Icons.search),
              onChanged: (value) {
                searchWithdrawalHistory(value);
              },
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          GestureDetector(
            onTap: () {
              showFilterBtmsheet();
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: const Color.fromRGBO(130, 130, 130, 1),
                    width: 0.5,
                  )),
              width: 50,
              height: 48,
              child: const Icon(Icons.filter_alt),
            ),
          )
        ],
      ),
    );
  }

  Widget withdrawalHistoryTile(WithdrawalModel data) {
    //var model = _transactionsController.filteredTransactions[index];
    return GestureDetector(
      onTap: () {
        Get.to(() => WithdrawalDetailsPage(
              model: data,
            ));
        // Get.to(() => TransactionDetails(model: model));
      },
      child: ListTile(
        minLeadingWidth: 10,
        visualDensity: const VisualDensity(vertical: -1),
        leading: CustomSvg(
          assetName: data.paymentType == 'CREDIT' ? inflow : outflow,
        ),
        title: Text(data.paymentType == null ? "DEBIT" : data.paymentType!,
            style: TextStyle(fontWeight: FontWeight.bold, color: getAppColor(Colors.black))),
        subtitle: Text(getStrDate(DateTime.parse(data.createdDate!), pattern: "yyyy-MM-dd") ?? '',
            style: const TextStyle(fontSize: 10, color: AppColors.grayColor)),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              data.paymentType == 'CREDIT'
                  ? '+ NGN ${formatCurrency(data.amount!)}'
                  : '- NGN ${formatCurrency(data.amount!)}',
              style: TextStyle(
                color: data.paymentType == 'CREDIT' ? Colors.green : primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            GestureDetector(
              onTap: () {
                Clipboard.setData(ClipboardData(text: data.refNo!)).then((_) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      elevation: 50,
                      backgroundColor: primaryColor,
                      content: const Text("ReferenceID copied to clipboard"),
                    ),
                  );
                });
              },
              child: SizedBox(
                width: 87,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${data.refNo}',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 10, color: AppColors.grayColor),
                      ),
                    ),
                    const SizedBox(
                      width: 3,
                    ),
                    const Icon(
                      Icons.copy,
                      color: Colors.grey,
                      size: 15,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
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
          return IntrinsicHeight(child: filterWithdrawalHistory());
        });
  }

  Widget filterWithdrawalHistory() {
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
                          fontSize: 16,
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
                  'Type',
                  style: TextStyle(fontSize: 14),
                ),
                /*  icon: Icon(
                  Icons.arrow_drop_down,
                  color: getAppColor(Colors.black45),
                ),
                iconSize: 30,
                buttonHeight: 50,
                buttonPadding: const EdgeInsets.only(left: 20, right: 10),
                dropdownDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ), */
                items: transactionType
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
                    return 'Please select a type';
                  }
                  return null;
                },
                onChanged: (value) {
                  selectedType = value.toString();
                },
                onSaved: (value) {
                  selectedType = value.toString();
                },
              ),
              const SizedBox(
                height: 10,
              ),
              LabelTextFormField(
                readOnly: true,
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
                      firstDate: DateTime(2000),
                      //DateTime.now() - not to allow to choose before today.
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
                    text: 'Apply Filter',
                    onpressed: () {
                      if (_formKey.currentState!.validate()) {
                        filterWithdrawalByDateAndType(selectedType, _dateController.text);
                      } else if (_dateController.text.isNotEmpty) {
                        filterAllWithdrawal(_dateController.text);
                      } else if (selectedType.isNotEmpty) {
                        filterAllWithdrawal(selectedType);
                      } else {}
                      Navigator.pop(context);
                    },
                    radius: 0,
                  )),
              const SizedBox(
                height: 10,
              ),
              SizedBox(
                  width: double.infinity,
                  child: Flatbutton(
                    text: 'Clear',
                    onpressed: () {
                      controller.newWithdrawalList.value = controller.withdrawalList;
                      selectedType = '';
                      _dateController.text = "";
                      Navigator.pop(context);
                    },
                    radius: 0,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

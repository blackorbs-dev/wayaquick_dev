import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/constants/csv_mixin.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';
import 'package:wayaquick/features/transaction/model/transaction_model.dart';
import 'package:wayaquick/features/transaction/views/transaction_details.dart';

import '../../../core/widgets/textform_field.dart';
import '../../../constants/dark_mode_helper.dart';

class Transactions extends StatefulWidget with TerminalMixin {
  const Transactions({Key? key}) : super(key: key);

  @override
  State<Transactions> createState() => _TransactionsState();
}

class _TransactionsState extends State<Transactions> {
  final _controller = Get.find<TransactionController>();
  final TextEditingController _dateController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  String selectedStatus = "";
  String channel = "";
  String? period;

  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color.fromRGBO(130, 130, 130, 1),
          width: 0,
        ),
      );

  void searchTransaction(String value) {
    if (value.isEmpty) {
      _controller.newList.value = _controller.transList;
    } else {
      _controller.newList.value = _controller.transList
          .where((element) =>
              element.refNo!.contains(value) ||
              element.customerEmail!.contains(value) ||
              element.customerName!.contains(value) ||
              element.customerPhone!.contains(value))
          .toList();
    }
  }

  void filterAllTransactions(String value) {
    _controller.newList.value = _controller.transList
        .where((element) =>
            element.channel! == value ||
            //   element.refNo! == value ||
            element.status! == value ||
            getStrDate(DateTime.parse(element.tranDate!), pattern: "yyyy-MM-dd") == value)
        .toList();
  }

  void filterTransactionsByDateAndStatus(String channel, String status, String date) {
    _controller.newList.value = _controller.transList
        .where((element) =>
            element.channel! == channel ||
            element.status! == status ||
            getStrDate(DateTime.parse(element.tranDate!), pattern: "yyyy-MM-dd") == date)
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _controller.getAllTransaction();
    //_controller.newList.value = _controller.transList;
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TransactionController>(
        id: 'Transactions',
        builder: (homeController) {
          return Scaffold(
            backgroundColor: Theme.of(context).primaryColor,
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                'Transactions',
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
                      padding: EdgeInsets.all(12.0),
                      child: Icon(Icons.filter_alt),
                    )),
                GestureDetector(
                    onTap: () {
                      List<List<dynamic>> data = _controller.transList
                          .map((e) => [
                                e.customerName,
                                e.customerEmail,
                                e.status,
                                //   e.createdDate,
                                e.amount,
                                e.fee,
                                e.customerPhone,
                                e.refNo,
                              ])
                          .toList();
                      data.insert(0, ["Name", "Email", "Status", "Amount", "fee", "Phone", "Ref No"]);

                      widget.exportToCsv(data, "transaction_list");
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.download),
                    )),
              ],
            ),
            body: Column(
              children: [
                const SizedBox(
                  height: 15,
                ),
                Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    child: TextField(
                      onChanged: (value) {
                        print("i am searching");
                        searchTransaction(value);
                      },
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
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
                          'Transactions',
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
                            if (_controller.isListLoading.value) {
                              return const Center(child: CircularProgressIndicator());
                            } else if (_controller.errorMessage.isNotEmpty) {
                              return const Center(child: Text('An error occurred'));
                            } else if (_controller.transList.isEmpty) {
                              return Center(
                                child: Text(
                                  'No Transactions yet',
                                  style: TextStyle(color: getAppColor(Colors.black)),
                                ),
                              );
                            } else if (_controller.transList.isEmpty) {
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
                                itemCount: _controller.newList.length,
                                itemBuilder: ((context, index) {
                                  TransactionModel _model = _controller.newList[index];
                                  // return GestureDetector();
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
          return IntrinsicHeight(child: filterTransaction());
        });
  }

  TextStyle? _textStyle({double fontsize = 15, Color color = Colors.black}) {
    return Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: color,
          fontSize: fontsize,
        );
  }

  Widget activityTile(TransactionModel data) {
    return GestureDetector(
      onTap: () {
        Get.to(() => TransactionDetails(
              model: data,
            ));
      },
      child: ListTile(
        minLeadingWidth: 10,
        visualDensity: const VisualDensity(vertical: -4),
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0),
          child: Container(
            height: 10,
            width: 10,
            decoration: BoxDecoration(
              color: getTransColor(data.status!),
              shape: BoxShape.circle,
            ),
          ),
        ),
        title: Text(
          "NGN ${data.amount!.toString()}",
          style: _textStyle(),
        ),
        subtitle: Text(data.customerName!, style: _textStyle(color: AppColors.grayColor)),
        trailing: Text(
          getStrDate(DateTime.parse(data.tranDate!), pattern: "yyyy-MM-dd") ?? '',
          style: _textStyle(fontsize: 10, color: AppColors.grayColor),
        ),
      ),
    );
  }

  Widget filterTransaction() {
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
                  'Channel',
                  style: TextStyle(fontSize: 14),
                ),
                /* icon: Icon(
                  Icons.arrow_drop_down,
                  color: getAppColor(Colors.black45),
                ), */
                /*  iconSize: 30,
                buttonHeight: 50,
                buttonPadding: const EdgeInsets.only(left: 20, right: 10),
                dropdownDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ), */
                items: channelType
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
                    return 'Please select a channel type';
                  }
                  return null;
                },
                onChanged: (value) {
                  channel = value.toString();
                },
                onSaved: (value) {
                  channel = value.toString();
                },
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
                  'Status',
                  style: TextStyle(fontSize: 14),
                ),
                /* icon: Icon(
                  Icons.arrow_drop_down,
                  color: getAppColor(Colors.black45),
                ),
                iconSize: 30,
                buttonHeight: 50,
                buttonPadding: const EdgeInsets.only(left: 20, right: 10),
                dropdownDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ), */
                items: statusType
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
                    return 'Please select a status';
                  }
                  return null;
                },
                onChanged: (value) {
                  selectedStatus = value.toString();
                },
                onSaved: (value) {
                  selectedStatus = value.toString();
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
                    text: 'Filter transaction',
                    onpressed: () {
                      if (_formKey.currentState!.validate()) {
                        filterTransactionsByDateAndStatus(channel, selectedStatus, _dateController.text);
                      } else if (_dateController.text.isNotEmpty) {
                        filterAllTransactions(_dateController.text);
                      } else if (channel.isNotEmpty) {
                        filterAllTransactions(channel);
                      } else if (selectedStatus.isNotEmpty) {
                        filterAllTransactions(selectedStatus);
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
                    text: 'Cancel Filter',
                    onpressed: () {
                      _controller.newList.value = _controller.transList;
                      channel = '';
                      selectedStatus = '';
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



// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';

import '../../../core/widgets/flat_button.dart';
import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class TransactionFilter extends StatefulWidget {
  const TransactionFilter({Key? key, required this.controller}) : super(key: key);
  final TransactionController controller;

  @override
  State<TransactionFilter> createState() => _TransactionFilterState();
}

class _TransactionFilterState extends State<TransactionFilter> {
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  // final _transactionController = widget.controller;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filter by date',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 16,
                ),
          ),
          const SizedBox(
            height: 15,
          ),
          LabelTextFormField(
            style: Theme.of(context).textTheme.bodyMedium,
            readOnly: true,
            hintText: 'From',
            labelText: 'Select Start date',
            controller: _startDateController,
            validator: (value) {
              if (value != '') {
                return null;
              } else {
                return "field cannot be empty";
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
                          primary: kPrimaryColor, // header background color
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
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2022), //DateTime.now() - not to allow to choose before today.
                  lastDate: DateTime.now());

              if (pickedDate != null) {
                //pickedDate output format => 2021-03-10 00:00:00.000
                String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);

                setState(() {
                  _startDateController.text = formattedDate; //set output date to TextField value.
                });
              } else {
                print("Date is not selected");
              }
            },
          ),
          const SizedBox(
            height: 15,
          ),
          LabelTextFormField(
            style: Theme.of(context).textTheme.bodyMedium,
            readOnly: true,
            hintText: 'To',
            labelText: 'Select End date',
            controller: _endDateController,
            validator: (value) {
              if (value != '') {
                return null;
              } else {
                return "field cannot be empty";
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
                          primary: kPrimaryColor, // header background color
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
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2022), //DateTime.now() - not to allow to choose before today.
                  lastDate: DateTime.now());

              if (pickedDate != null) {
                print(pickedDate);
                String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
                print(formattedDate);

                setState(() {
                  _endDateController.text = formattedDate;
                });
              } else {
                print("Date is not selected");
              }
            },
          ),
          Obx(
            () => SizedBox(
                width: double.infinity,
                child: Flatbutton(
                  loading: widget.controller.isLoading.value,
                  text: 'Apply filter',
                  onpressed: () {
                    widget.controller.getTransactionByDate(
                        onSuccess: onSuccess, startDate: _startDateController.text, endDate: _endDateController.text);
                  },
                  radius: 0,
                )),
          ),
          SizedBox(
              width: double.infinity,
              child: Flatbutton(
                text: 'Cancel filter',
                onpressed: () {
                  Navigator.pop(context);
                },
                radius: 0,
              ))
        ],
      ),
    );
  }

  void onSuccess() {
    Navigator.pop(context);
    setState(() {});
  }
}

// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/helpers/functions.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';

import '../../../core/Theme/app_color.dart';
import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class TotalRevenue extends StatefulWidget {
  const TotalRevenue({
    Key? key,
    required TransactionController transactionController,
  })  : _transactionController = transactionController,
        super(key: key);

  final TransactionController _transactionController;

  @override
  State<TotalRevenue> createState() => _TotalRevenueState();
}

class _TotalRevenueState extends State<TotalRevenue> {
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _startDate = '';

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: getAppColor(AppColors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8), // Adjust radius here
      ),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            // borderRadius: BorderRadius.circular(6),
            color: getAppColor(AppColors.white),
            border: Border.all(
              width: 1.5,
              color: getAppColor(AppColors.white),
            )),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Revenue',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontSize: 10, color: kPrimaryColor, fontWeight: FontWeight.w400),
                ),
                /*   const SizedBox(
                  height: 3,
                ),
                _startDate == ''
                    ? Text('From: ',
                        style: TextStyle(color: getAppColor(kOnboardingColor2), fontSize: 12))
                    : RichText(
                        text: TextSpan(
                          text: 'From: ',
                          style: TextStyle(
                              color: getAppColor(Colors.black), fontSize: 12,),
                          children: <TextSpan>[
                            TextSpan(
                                text: _startDateController.text,
                                style: TextStyle(
                                  color: getAppColor(Colors.black), fontSize: 8
                                ),),
                            TextSpan(
                                text: ' To ',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(fontSize: 8)),
                            TextSpan(
                                text: _endDateController.text,
                                style: TextStyle(
                                    color: getAppColor(Colors.black), fontSize: 8
                                )),
                          ],
                        ),
                      ),
              */
              ],
            ),
            Row(
              children: [
                Text(
                    widget._transactionController.totalRevenue == null
                        ? 'NGN 0.00'
                        : "NGN ${formatCurrency(widget._transactionController.totalRevenue)}",
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(fontSize: 13, color: getAppColor(Colors.black))),
                const SizedBox(
                  width: 5,
                ),
                GestureDetector(
                  onTap: () {
                    // widget._transactionController.getAllTransaction();
                    showModalBottomSheet(
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10),
                          ),
                        ),
                        builder: (builder) {
                          return IntrinsicHeight(child: transactionFilter());
                        });
                  },
                  child: const Icon(
                    Icons.calendar_month,
                    color: Colors.red,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget transactionFilter() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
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
                    loading: widget._transactionController.isLoading.value,
                    text: 'Apply filter',
                    onpressed: () {
                      if (_formKey.currentState!.validate()) {
                        widget._transactionController.getTransactionByDate(
                            onSuccess: onSuccess,
                            startDate: _startDateController.text,
                            endDate: _endDateController.text);
                      }
                    },
                    radius: 0,
                  )),
            ),
            SizedBox(
                width: double.infinity,
                child: Flatbutton(
                  text: 'Cancel filter',
                  onpressed: () {
                    _startDateController.text = '';
                    _endDateController.text = "";
                    Navigator.pop(context);
                  },
                  radius: 0,
                ))
          ],
        ),
      ),
    );
  }

  void onSuccess() {
    Navigator.pop(context);
    setState(() {
      _startDate = _startDateController.text;
    });
  }
}

// ignore_for_file: prefer_const_constructors
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/strings.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/constants/csv_mixin.dart';
import 'package:wayaquick/features/payment_link/controller/payment_link_controller.dart';
import 'package:wayaquick/features/payment_link/model/payment_link_model.dart';
import 'package:wayaquick/features/payment_link/views/create_onetime_link.dart';
import 'package:wayaquick/features/payment_link/views/create_subscription_link.dart';
import 'package:wayaquick/features/payment_link/views/payment_link_details_page.dart';
import 'package:wayaquick/features/payment_link/views/recurrent_link.dart';

import '../../../constants/dark_mode_helper.dart';

class PaymentLinks extends StatefulWidget with TerminalMixin {
  const PaymentLinks({Key? key}) : super(key: key);

  @override
  State<PaymentLinks> createState() => _PaymentLinksState();
}


class _PaymentLinksState extends State<PaymentLinks> {
  final _paymentController = Get.find<PaymentLinkController>();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _selectedValueController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  String selectedValue = "";

  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color.fromRGBO(130, 130, 130, 1),
          width: 0,
        ),
      );

  final PaymentLinkController _paymentLinkController = Get.put(PaymentLinkController());

  void searchPaymentLinks(String value) {
    if (value.isEmpty) {
      _paymentLinkController.newPaymentList.value = _paymentLinkController.paymentLinkList;
    } else {
      _paymentLinkController.newPaymentList.value = _paymentLinkController.paymentLinkList
          .where((element) =>
              element.paymentLinkId!.toLowerCase().contains(value.toLowerCase().toString()) ||
              element.paymentLinkName!.toLowerCase().contains(value.toString().toLowerCase()))
          .toList();
    }
  }

  void filterPayment(String value) {
    _paymentLinkController.newPaymentList.value = _paymentLinkController.paymentLinkList
        .where((element) =>
            element.status! == value ||
            getStrDate(DateTime.parse(element.createdDate!), pattern: "yyyy-MM-dd") == value)
        .toList();
  }

  void filterPaymentLinksByDateAndStatus(String status, String date) {
    _paymentLinkController.newPaymentList.value = _paymentLinkController.paymentLinkList
        .where((element) =>
            element.status! == status ||
            getStrDate(DateTime.parse(element.createdDate!), pattern: "yyyy-MM-dd") == date)
        .toList();
  }

  @override
  void initState() {
    _paymentLinkController.getAllPayment();
    _paymentLinkController.newPaymentList.value = _paymentLinkController.paymentLinkList;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        centerTitle: true,
        title: Text(paymentLink),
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
                print("i am here yyyyy ${_paymentLinkController.newPaymentList.length}");
                int value = 0;
                List<List<dynamic>> data = _paymentLinkController.newPaymentList.map((e) {
                  if (value == 0) {
                    value++;
                    return [
                      // "Payment Link ID",
                      '' as dynamic,
                    ];
                  } else {
                    value++;
                    return [
                      e.paymentLinkId!,
                      e.status!,
                      e.paymentLinkName!,
                      getStrDate(DateTime.parse(e.createdDate!), pattern: "yMMMMEEEEd") ?? '',
                      getPaymentLinkType(e.intervalType ?? 'One-time payment Link'),
                      "NGN ${e.payableAmount!}",
                      e.customerPaymentLink!,
                    ];
                  }
                }).toList();
                print("Printed i am 333");
                data.insert(0, [
                  "Payment Link ID",
                  "Status",
                  "Payment Link Name",
                  "Date Created",
                  "Payment Link Type",
                  "Payable Amount",
                  "Payment Link"
                ]);

                print("Printed i am here");

                widget.exportToCsv(data, "payment_links");
              },
              child: const Padding(
                padding: EdgeInsets.all(12.0),
                child: Icon(Icons.download),
              )),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
              context: context,
              builder: (_) => AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
                    content: Builder(
                      builder: (context) {
                        // Get available height and width of the build area of this widget. Make a choice depending on the size.
                        var height = MediaQuery.of(context).size.height;
                        var width = MediaQuery.of(context).size.width;

                        return SizedBox(
                          height: height * 0.28,
                          width: width,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                chooseLinkType,
                                style: Get.theme.textTheme.headlineMedium
                                    ?.copyWith(color: getAppColor(Colors.black), fontSize: 12),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => CreateOneTimeLink());
                                },
                                child: Row(
                                  children: [
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: const [
                                        CustomSvg(assetName: oneTimeSvg),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            oneTimePayment,
                                            style: Get.theme.textTheme.headlineMedium
                                                ?.copyWith(color: getAppColor(Colors.black), fontSize: 12),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            oneTimePaymentText,
                                            style: TextStyle(fontSize: 10, color: getAppColor(Colors.black)),

                                            // textAlign: TextAlign.justify,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          child: Text(choose),
                                          decoration: BoxDecoration(
                                            color: kPrimaryColor,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Divider(),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => CreateSubscriptionLink());
                                },
                                child: Row(
                                  children: [
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: const [
                                        CustomSvg(assetName: recurringSvg),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            subscriptionPayment,
                                            style: Get.theme.textTheme.headlineMedium
                                                ?.copyWith(color: getAppColor(Colors.black), fontSize: 12),
                                          ),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            recurringPaymentText,
                                            style: TextStyle(fontSize: 10, color: getAppColor(Colors.black)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          child: Text(choose),
                                          decoration: BoxDecoration(
                                            color: kPrimaryColor,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ));
        },
        child: Icon(
          Icons.add,
          size: 30,
          color: getAppColor(Colors.white),
        ),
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
                  searchPaymentLinks(value);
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
                    hintText: typeReferenceId,
                    fillColor: getAppColor(Colors.white70)),
              )),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: getAppColor(Colors.white),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    paymentLink,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontSize: Get.textScaleFactor * 20,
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
                      if (_paymentController.isListLoading.value) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (_paymentController.errorMessage.isNotEmpty) {
                        return const Center(child: Text('An error occurred'));
                      } else if (_paymentController.newPaymentList.isEmpty) {
                        return Center(
                          child: Text(
                            'No Payment Link Record Found',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                        );
                      } else {
                        return ListView.separated(
                          separatorBuilder: (context, index) {
                            return const Divider();
                          },
                          itemCount: _paymentLinkController.newPaymentList.length,
                          itemBuilder: ((context, index) {
                            PaymentLinkModel _model = _paymentLinkController.newPaymentList[index];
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
  }

  Widget activityTile(PaymentLinkModel _model) {
    return GestureDetector(
      onTap: () {
        print(_model);
        if (_model.paymentLinkType! == "CUSTOMER_SUBSCRIPTION_PAYMENT_LINK") {
          Get.to(() => PaymentLinkDetailsPage(
                model: _model,
              ));
        } else {
          Get.to(() => RecurrentPaymentLinkPage(
                model: _model,
              ));
        }
      },
      child: ListTile(
        minLeadingWidth: 10,
        visualDensity: const VisualDensity(vertical: -4),
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0),
          child: Container(
            height: 10,
            width: 10,
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
          ),
        ),
        title: Text(
          _model.paymentLinkName!,
          style: _textStyle(fontsize: 16, color: getAppColor(Colors.black)),
        ),
        subtitle: Text('NGN ${formatMoney(_model.payableAmount!.toString())}',
            style: _textStyle(fontsize: 12, color: AppColors.grayColor)),
        trailing: Text(
          getStrDate(DateTime.parse(_model.createdDate!), pattern: "yyyy-MM-dd") ?? '',
          style: _textStyle(fontsize: 12, color: AppColors.grayColor),
        ),
      ),
    );
  }

  Widget payLinksTile() {
    return GestureDetector(
      onTap: () {
        // Get.to(() => RecurrentPaymentLinkPage(model: _model));
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 10,
                width: 10,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(
                width: 15,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Go Tv Subscriptions',
                    style: _textStyle(),
                  ),
                  Text('Subscribers name', style: _textStyle(color: AppColors.grayColor)),
                ],
              ),
            ],
          ),
          Text(
            'Subscription',
            style: _textStyle(color: AppColors.grayColor, fontsize: 12),
          ),
          Text(
            '1d',
            style: _textStyle(fontsize: 12, color: AppColors.grayColor),
          ),
        ],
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
          return IntrinsicHeight(child: filterPaymentLinks());
        });
  }

  Widget filterPaymentLinks() {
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
                  contentPadding: EdgeInsets.all(12),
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
                items: paymentStatusType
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
                suffixIcon: Icon(Icons.calendar_month),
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
                    text: 'Filter Payment Links',
                    onpressed: () {
                      if (_formKey.currentState!.validate()) {
                        filterPaymentLinksByDateAndStatus(selectedValue, _dateController.text);
                      } else if (_dateController.text.isNotEmpty) {
                        filterPayment(_dateController.text);
                      } else if (selectedValue.isNotEmpty) {
                        filterPayment(selectedValue);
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
                      _paymentLinkController.newPaymentList.value = _paymentLinkController.paymentLinkList;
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

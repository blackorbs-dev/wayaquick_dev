import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/constants/csv_mixin.dart';
import 'package:wayaquick/features/customers/controller/customer_controller.dart';
import 'package:wayaquick/features/customers/model/customer_model.dart';
import 'package:wayaquick/features/customers/views/create_new_customer.dart';
import 'package:wayaquick/features/customers/views/customers_detail.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';
import 'package:wayaquick/features/transaction/model/transaction_model.dart';

import '../../../core/Theme/app_color.dart';
import '../../../core/widgets/textform_field.dart';
import '../../../constants/dark_mode_helper.dart';

class Customers extends StatefulWidget with TerminalMixin {
  const Customers({
    Key? key,
  }) : super(key: key);

  @override
  State<Customers> createState() => _CustomersState();
}

class _CustomersState extends State<Customers> {
  final _controller = Get.find<CustomerController>();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _dateController = TextEditingController();
  String selectedStatus = "";
  String avoidedCustomer = "";

  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color.fromRGBO(130, 130, 130, 1),
          width: 0,
        ),
      );

  final CustomerController _customerController = Get.put(CustomerController());

  final TransactionController _transactionController = Get.put(TransactionController());

  List<TransactionModel> newlist = [];

  void getCustomerTransaction(TransactionModel data) {
    newlist = _controller.transList.where((element) => element.customerId! == data.customerId!).toList();
    newlist.forEach(((element) => print(element.customerId!)));
  }

  void filterAllCustomers(String value) {
    _controller.customerList.value = _controller.customerList
        .where((element) =>
            element.status! == value ||
            element.customerAvoided! == true ||
            getStrDate(DateTime.parse(element.createdDate!), pattern: "yyyy-MM-dd") == value)
        .toList();
  }

  void filterCustomersByDateAndStatus(bool avoided, String status, String date) {
    _controller.customerList.value = _controller.customerList
        .where((element) =>
            element.status! == status &&
            element.customerAvoided! == avoided &&
            getStrDate(DateTime.parse(element.createdDate!), pattern: "yyyy-MM-dd") == date)
        .toList();
  }

  @override
  void initState() {
    _customerController.getAllCustomers();
    _customerController.newCustomerList.value = _customerController.customerList;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Customers'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        actions: [
          GestureDetector(
              onTap: showFilterBtmsheet,
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.filter_alt),
              )),
          GestureDetector(
              onTap: () {
                print("i am here ${_customerController.newCustomerList.length}");

                List<List<dynamic>> data = _customerController.newCustomerList
                    .map((e) => [
                          e.customerName,
                          e.customerEmail,
                          e.createdDate,
                          e.customerPhone,
                          e.customerId,
                          e.status,
                        ])
                    .toList();
                data.insert(0, ["Name", "Email", "Date", "Phone", "Customer ID", "Status"]);
                widget.exportToCsv(data, "Customer_list");
              },
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.download),
              )),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => const CreateNewCustomer());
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
                  _customerController.searchCustomer(value);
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
                    hintText: "Type in your Customer id",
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
                    'Customers',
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
                      } else if (_controller.newCustomerList.isEmpty) {
                        return Center(
                          child: Text(
                            'No Customer yet',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                        );
                      } else if (_controller.newCustomerList.isEmpty) {
                        return Center(
                          child: Text(
                            'No Records found',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                        );
                      } else {
                        return Obx(
                          () => ListView.separated(
                            separatorBuilder: (context, index) {
                              return const Divider();
                            },
                            itemCount: _customerController.newCustomerList.length,
                            itemBuilder: ((context, index) {
                              CustomerModel _model = _customerController.newCustomerList[index];
                              // return GestureDetector();
                              return activityTile(_model);
                            }),
                          ),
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

  Widget activityTile(CustomerModel _model) {
    return GestureDetector(
      onTap: () {
        Get.to(() => CustomersDetails(model: _model));
      },
      child: ListTile(
        minLeadingWidth: 10,
        visualDensity: const VisualDensity(vertical: -4),
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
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
          _model.fullName,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Text(_model.customerEmail!, style: const TextStyle(fontSize: 12)),
        trailing: Text(
          getStrDate(DateTime.parse(_model.createdDate!), pattern: "yyyy-MM-dd") ?? '',
          style: const TextStyle(fontSize: 10),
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
          return IntrinsicHeight(child: filterCustomers());
        });
  }

  Widget filterCustomers() {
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
                items: customerFilterType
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
                    return 'Please select a status type';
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
                  ' Customer Status',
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
                items: customerStatus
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
                    return 'Please select';
                  }
                  return null;
                },
                onChanged: (value) {
                  avoidedCustomer = value.toString();
                },
                onSaved: (value) {
                  avoidedCustomer = value.toString();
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
                    text: 'Filter Customers',
                    onpressed: () {
                      if (_formKey.currentState!.validate()) {
                        filterCustomersByDateAndStatus(avoidedCustomer as bool, selectedStatus, _dateController.text);
                      } else if (_dateController.text.isNotEmpty) {
                        filterAllCustomers(_dateController.text);
                      } else if (avoidedCustomer.isNotEmpty) {
                        filterAllCustomers(avoidedCustomer);
                      } else if (selectedStatus.isNotEmpty) {
                        filterAllCustomers(selectedStatus);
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
                      _controller.newCustomerList.value = _controller.customerList;
                      avoidedCustomer = '';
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

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/dispute/controller/dispute_controller.dart';
import 'package:wayaquick/features/dispute/model/dispute_model.dart';
import 'package:wayaquick/features/dispute/views/create_dispute.dart';
import 'package:wayaquick/features/dispute/views/dispute_details.dart';
import 'package:wayaquick/features/dispute/widgets/dispute_status.dart';

import '../../../core/widgets/textform_field.dart';
import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';
import 'dispute_response_screen.dart';


class Dispute extends StatefulWidget {
  const Dispute({Key? key}) : super(key: key);

  @override
  State<Dispute> createState() => _DisputeState();
}

class _DisputeState extends State<Dispute> {
  final TextEditingController _dateController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String selectedValue = "";
  String selectedStatus = "";

  final DisputeController _disputeController = Get.put(DisputeController());

  void searchDisputes(String value) {
    if (value.isEmpty) {
      _disputeController.newDisputeList.value = _disputeController.disputeList;
    } else {
    void filterDisputesByDateAndStatus(String status, String type, String date) {
  _disputeController.newDisputeList.value = _disputeController.disputeList
      .where((element) =>
          (status.isEmpty || disputeResponse(element.disputeResolutionStatus!) == status) &&
          (type.isEmpty || element.disputeType! == type) &&
          (date.isEmpty || getStrDate(DateTime.parse(element.dateCreated!), pattern: "yyyy-MM-dd") == date))
      .toList();
}


      _disputeController.newDisputeList.value =
          _disputeController.disputeList.where((element) => element.customerEmail!.contains(value.toString())).toList();
    }
  }

  void filterAllDisputes(String value) {
    _disputeController.newDisputeList.value = _disputeController.disputeList
        .where((element) =>
            disputeResponse(element.disputeResolutionStatus!) == value ||
            element.disputeType! == value ||
            getStrDate(DateTime.parse(element.dateCreated!), pattern: "yyyy-MM-dd") == value)
        .toList();
  }

 void filterDisputesByDateAndStatus(String status, String type, String date) {
  _disputeController.newDisputeList.value = _disputeController.disputeList
      .where((element) =>
          (status.isEmpty || disputeResponse(element.disputeResolutionStatus!) == status) &&
          (type.isEmpty || element.disputeType! == type) &&
          (date.isEmpty || getStrDate(DateTime.parse(element.dateCreated!), pattern: "yyyy-MM-dd") == date))
      .toList();
}

@override
void initState() {
  _disputeController.getAllDisputes();
  _disputeController.getDisputeStats();
  super.initState();
}


  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _disputeController.isLoading.value,
        child: GetBuilder<DisputeController>(
            id: 'DisputeStatus',
            builder: (homeController) {
              ScreenUtil.init(context);
              return Scaffold(
                backgroundColor: getAppColor(Colors.white),
                appBar: AppBar(
                  //foregroundColor: getAppColor(Colors.white),
                  title: Text('Dispute', style: Theme.of(context).textTheme.headlineMedium),
                  centerTitle: true,
                  backgroundColor: Theme.of(context).primaryColor,
                  elevation: 0,
                ),
                body: Column(
                  children: [
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                      child: Container(
                        alignment: Alignment.center,
                        width: double.maxFinite,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                          GestureDetector(
  onTap: () {
    Get.to(() => const CreateDisputeScreen());
  },
  child: Card(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
    elevation: 3,
    child: Container(
      alignment: Alignment.center,
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: getAppColor(AppColors.primary),
      ),
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: const Text(
        'CREATE DISPUTE',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ),
),

                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                DisputeStatus(
                                    value: _disputeController.disputeResponse.isNotEmpty
                                        ? _disputeController.disputeResponse[0].count.toString()
                                        : '0',
                                    text: 'Total Dispute\nWon',
                                    color: Colors.green),
                                DisputeStatus(
                                    value: _disputeController.disputeResponse.length >= 2
                                        ? _disputeController.disputeResponse[1].count.toString()
                                        : '0',
                                    text: 'Total Dispute\nUnder Review',
                                    color: kPrimaryColor),
                                DisputeStatus(
                                    value: _disputeController.disputeResponse.length >= 3
                                        ? _disputeController.disputeResponse[2].count.toString()
                                        : '0',
                                    text: 'Total Lost\nDispute',
                                    color: Colors.grey),
                                DisputeStatus(
                                    value: _disputeController.disputeResponse.length >= 4
                                        ? _disputeController.disputeResponse[3].count.toString()
                                        : '0',
                                    text: 'Total\nDispute',
                                    color: Colors.deepOrange),
                              ],
                            ),
                          ],
                        ),
                      ),
                      color: getAppColor(AppColors.background),
                    ),
                    Flexible(
                        child: Card(
                      elevation: 0,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(topRight: Radius.circular(25), topLeft: Radius.circular(25)),
                      ),
                      color: getAppColor(AppColors.background),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(25),
                              topRight: Radius.circular(25),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              searchDispute(),
                              const SizedBox(
                                height: 10,
                              ),
                             Expanded(
  child: Obx(() {
    if (_disputeController.isListLoading.value) {
      return const Center(child: CircularProgressIndicator());
    } else if (_disputeController.errorMessage.isNotEmpty) {
      return const Center(child: Text('An error occurred'));
    } else if (_disputeController.disputeList.isEmpty) {
      return Center(
        child: Text(
          'No Dispute record yet',
          style: TextStyle(color: getAppColor(Colors.black)),
        ),
      );
    } else if (_disputeController.newDisputeList.isEmpty) {
      return Center(
        child: Text(
          'No Records found',
          style: TextStyle(color: getAppColor(Colors.black)),
        ),
      );
    } else {
      // NEW: Single table with all rows
      return disputeTable(_disputeController.newDisputeList);
    }
  }),
),
  // activityTile(_terminalController.acquiredTerminalsList.value)
                            ],
                          ),
                        ),
                      ),
                    ))
                  ],
                ),
              );
            }),
      ),
    );
  }

  Widget searchDispute() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 15.0,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: LabelTextFormField(
              hintText: 'Search with dispute id or customer email',
              suffixIcon: const Icon(Icons.search),
              onChanged: (value) {
                searchDisputes(value);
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
              width: 50,
              height: 48,
              child: const Icon(Icons.filter_alt),
            ),
          ),
          // GestureDetector(
          //   onTap: () {
          //     //showFilterBtmsheet();
          //   },
          //   child: Container(
          //     padding: const EdgeInsets.all(8),
          //     width: 50,
          //     height: 48,
          //     child: const Icon(Icons.calendar_month),
          //   ),
          // )
        ],
      ),
    );
  }

 
Widget activityTile(DisputeModel model) {
  final disputeId = model.merchantComplaintId ?? model.merchantDisputeId ?? '';
  final amount = model.disputeAmount?.toDouble() ?? model.transactionAmount?.toDouble() ?? 0.0;
  final charge = model.transactionCharge?.toDouble() ?? 0.0;
  final createdDate = model.dateCreated?.split(' ').first ?? '';
  final status = model.disputeStatus ?? model.disputeResolutionStatus ?? '';
  final type = model.disputeType ?? '';

  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: DataTable(
      columns: const [
        DataColumn(label: Text('Dispute ID', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Dispute Status', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Dispute Type', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Amount', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Transaction Charge', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Date Created', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Action', style: TextStyle(fontWeight: FontWeight.bold))),
      ],
      rows: [
        DataRow(
          cells: [
            DataCell(Text(disputeId)),
            DataCell(Text(status)),
            DataCell(Text(type)),
            DataCell(Text('NGN ${amount.toStringAsFixed(0)}')),
            DataCell(Text('NGN ${charge.toStringAsFixed(0)}')),
            DataCell(Text(createdDate)),
            DataCell(
              InkWell(
                onTap: () => Get.to(() => DisputeDetails(model: model)),
                child: const Text(
                  'View More',
                  style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

// Helper function (your existing one)
Widget _info(String title, String? value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      Text(value ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
    ],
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
          return IntrinsicHeight(child: filterDisputes());
        });
  }

  Widget filterDisputes() {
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
              fieldLabel('Select Dispute Type', true),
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
                  'Select Dispute Type',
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
                items: disputeType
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
              fieldLabel('Select Dispute Status', true),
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
                  'Select Dispute Status',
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
                items: disputeStatus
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
                    text: 'Filter Disputes',
                    onpressed: () {
                      if (_formKey.currentState!.validate()) {
                        filterDisputesByDateAndStatus(selectedStatus, selectedValue, _dateController.text);
                      } else if (_dateController.text.isNotEmpty) {
                        filterAllDisputes(_dateController.text);
                      } else if (selectedValue.isNotEmpty) {
                        filterAllDisputes(selectedValue);
                      } else if (selectedStatus.isNotEmpty) {
                        filterAllDisputes(selectedStatus);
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
                    text: 'Cancel filter',
                    onpressed: () {
                      _disputeController.newDisputeList.value = _disputeController.disputeList;
                      selectedValue = '';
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

  Widget disputeTable(List<DisputeModel> disputes) {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: DataTable(
      headingRowColor: MaterialStateProperty.resolveWith(
        (states) => Colors.grey[200], // Optional: header background
      ),
      columns: const [
        DataColumn(label: Text('Dispute ID', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Dispute Status', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Dispute Type', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Amount', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Transaction Charge', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Date Created', style: TextStyle(fontWeight: FontWeight.bold))),
        DataColumn(label: Text('Action', style: TextStyle(fontWeight: FontWeight.bold))),
      ],
      rows: disputes.map((model) {
        final disputeId = model.merchantComplaintId ?? model.merchantDisputeId ?? '';
        final amount = model.disputeAmount?.toDouble() ?? model.transactionAmount?.toDouble() ?? 0.0;
        final charge = model.transactionCharge?.toDouble() ?? 0.0;
        final createdDate = model.dateCreated?.split(' ').first ?? '';
        final status = model.disputeStatus ?? model.disputeResolutionStatus ?? '';
        final type = model.disputeType ?? '';

        return DataRow(
          cells: [
            DataCell(Text(disputeId)),
            DataCell(Text(status)),
            DataCell(Text(type)),
            DataCell(Text('NGN ${amount.toStringAsFixed(0)}')),
            DataCell(Text('NGN ${charge.toStringAsFixed(0)}')),
            DataCell(Text(createdDate)),
            DataCell(
              InkWell(
                onTap: () => Get.to(() => DisputeDetails(model: model)),
                child: const Text(
                  'View More',
                  style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        );
      }).toList(),
    ),
  );
}

}

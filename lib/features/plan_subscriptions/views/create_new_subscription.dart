import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:datetime_picker_formfield_new/datetime_picker_formfield.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/features/customers/controller/customer_controller.dart';
import 'package:wayaquick/features/customers/model/customer_model.dart';
import 'package:wayaquick/features/customers/views/create_new_customer.dart';
import 'package:wayaquick/features/plan_subscriptions/controller/plan_controller.dart';
import 'package:wayaquick/features/plan_subscriptions/model/plans_model.dart';
import 'package:wayaquick/features/plan_subscriptions/views/create_new_plan.dart';

import '../../../core/widgets/textform_field.dart';
import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class CreateNewSubscription extends StatefulWidget {
  const CreateNewSubscription({Key? key}) : super(key: key);

  @override
  State<CreateNewSubscription> createState() => _CreateNewSubscriptionState();
}

class _CreateNewSubscriptionState extends State<CreateNewSubscription> {
  final format = DateFormat("yyyy-MM-ddTHH:mm:ss");

  String? selectedValue;
  String? selectedCustomer;
  String? selectedCustomerId;
  bool notifyCustomer = false;
  bool linkExpire = false;
  bool terms = false;
  late PlansModel plansModel;
  final PlanController _planController = Get.put(PlanController());
  final CustomerController _customerController = Get.put(CustomerController());
  final TextEditingController _subDateController = TextEditingController();
  final TextEditingController _totalCount = TextEditingController();
  final TextEditingController _note = TextEditingController();
  final TextEditingController _immediatesubTime = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _planController.getAllPlans();
      _planController.newPlanList.value = _planController.planList;
      _customerController.getAllCustomers();
      _customerController.newCustomerList.value = _customerController.customerList;
    });
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Obx(() => BlurryModalProgressHUD(
          inAsyncCall: _planController.isCreatePlanLoading.value,
          child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: const Text('Create Subscription'),
              foregroundColor: getAppColor(Colors.white),
              backgroundColor: kPrimaryColor,
              elevation: 0.5,
            ),
            body: SafeArea(
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 20,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              fieldLabel('Select Plan', true),
                              SizedBox(
                                  width: Get.width * 0.30,
                                  child: BtnElevated(
                                    child: const Text('Create Plan'),
                                    onPressed: () {
                                      //Navigator.pop(context);
                                      Get.to(() => const CreateNewPlan());
                                    },
                                    btnRadius: 5,
                                    btnHeight: 30,
                                  )),
                            ],
                          ),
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
                              'Select a Plan',
                              style: TextStyle(color: brandColorDark),
                            ),
                            /*  icon: Icon(
                            Icons.arrow_drop_down,
                            color: getAppColor(Colors.black45),
                          ),
                          iconSize: 30,
                          style: TextStyle(color: brandColorDark),
                          buttonHeight: 50,
                          buttonPadding: const EdgeInsets.only(left: 20, right: 10),
                          dropdownDecoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          ), */
                            items: _planController.planResponse
                                .map((item) => DropdownMenuItem<String>(
                                      value: item.planName!,
                                      child: Text(
                                        item.planName!,
                                        style: const TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                    ))
                                .toList(),
                            validator: (value) {
                              if (value == null) {
                                return 'Please select a plan';
                              }
                              if (value.isEmpty) {
                                return 'You do not have a plan yet, kindly create one!';
                              }
                              return null;
                            },
                            onChanged: (value) {
                              selectedValue = value.toString();
                              plansModel =
                                  _planController.planResponse.firstWhere((element) => element.planName == value);
                            },
                            onSaved: (value) {
                              selectedValue = value.toString();
                            },
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          fieldLabel('Start Date', true),
                          Row(
                            children: [
                              Checkbox(
                                  activeColor: primaryColor,
                                  value: terms,
                                  onChanged: (bool? val) {
                                    setState(() {
                                      terms = val!;
                                    });
                                  }),
                              const Text(
                                'Immediate,subscriptions start with the first payment',
                                style: TextStyle(fontSize: 12.0, color: Colors.grey),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          DateTimeField(
                              decoration: const InputDecoration(
                                suffixIcon: Icon(Icons.calendar_month),
                                hintText: 'MM-DD-YY',
                              ),
                              format: format,
                              controller: _immediatesubTime,
                              onShowPicker: (context, currentValue) async {
                                final date = await showDatePicker(
                                    context: context,
                                    firstDate: DateTime(2000),
                                    initialDate: currentValue ?? DateTime.now(),
                                    lastDate: DateTime(2100));
                                if (date != null) {
                                  final time = await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay.fromDateTime(currentValue ?? DateTime.now()),
                                  );
                                  return DateTimeField.combine(date, time);
                                } else {
                                  return currentValue;
                                }
                              }),
                          SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: const Text('Date from which the subscription should start',
                                style: TextStyle(fontSize: 10.0, color: Colors.grey), textAlign: TextAlign.start),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          LabelTextFormField(
                            labelstyle: Theme.of(context).textTheme.displaySmall,
                            controller: _totalCount,
                            labelText: 'Total Count',
                            hintText: 'No.of billing cycles to be charged',
                            validator: (value) {
                              if (value != '') {
                                return null;
                              } else {
                                return "Count cannot be empty!";
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const Text(
                                'Can\'t find a customer?',
                                style: TextStyle(fontSize: 10, color: Colors.grey),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              SizedBox(
                                  width: Get.width * 0.35,
                                  child: BtnElevated(
                                    child: const Text('Create Now'),
                                    onPressed: () {
                                      //Navigator.pop(context);
                                      Get.to(() => const CreateNewCustomer());
                                    },
                                    btnRadius: 5,
                                    btnHeight: 30,
                                  )),
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          fieldLabel('Select a Customer', true),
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
                              'AsTus Maggi',
                              style: TextStyle(color: brandColorDark),
                            ),
                            /*   icon:  Icon(
                            Icons.arrow_drop_down,
                            color: getAppColor(Colors.black45),
                          ),
                          iconSize: 30,
                          style: TextStyle(color: brandColorDark),
                          buttonHeight: 50,
                          buttonPadding: const EdgeInsets.only(left: 20, right: 10),
                          dropdownDecoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          ), */

                            items: _customerController.customerList
                                .map((customerItem) => DropdownMenuItem<dynamic>(
                                      value: customerItem,
                                      child: Text(
                                        customerItem.fullName,
                                        style: const TextStyle(
                                          fontSize: 14,
                                        ),
                                      ),
                                    ))
                                .toList(),
                            validator: (values) {
                              if (values == null) {
                                return 'Please select a Customer';
                              }
                              return null;
                            },
                            onChanged: (values) {
                              var customerObject = values as CustomerModel;
                              selectedCustomer = customerObject.fullName;
                              selectedCustomerId = customerObject.customerId;
                            },
                            onSaved: (values) {
                              var customerObject = values as CustomerModel;
                              selectedCustomer = customerObject.fullName;
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          fieldLabel('Start Date', true),
                          const SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              Checkbox(
                                  activeColor: primaryColor,
                                  value: notifyCustomer,
                                  onChanged: (bool? val) {
                                    setState(() {
                                      notifyCustomer = val!;
                                    });
                                  }),
                              Text(
                                'Notify Customer',
                                style: TextStyle(fontSize: 14, color: getAppColor(Colors.black)),
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Checkbox(
                                  activeColor: primaryColor,
                                  value: linkExpire,
                                  onChanged: (bool? val) {
                                    setState(() {
                                      linkExpire = val!;
                                    });
                                  }),
                              Text(
                                'Link Expire Date',
                                style: TextStyle(fontSize: 14, color: getAppColor(Colors.black)),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            // readOnly: true,
                            hintText: 'DD-MM-YYYY',
                            suffixIcon: const Icon(Icons.calendar_month),
                            controller: _subDateController,
                            validator: (values) {
                              if (values != '') {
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
                                  initialEntryMode: DatePickerEntryMode.calendarOnly,
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(2000), //DateTime.now() - not to allow to choose before today.
                                  lastDate: DateTime(2101));

                              if (pickedDate != null) {
                                String formattedDate = DateFormat('yyyy-MM-ddTHH:mm:ss').format(pickedDate);
                                print(formattedDate);

                                setState(() {
                                  _subDateController.text = formattedDate; //set output date to TextField value.
                                });
                              } else {}
                            },
                            onChanged: (values) {},
                          ),
                          LabelTextFormField(
                            labelstyle: Theme.of(context).textTheme.displaySmall,
                            labelText: 'Add Note',
                            controller: _note,
                            hintText: 'Describe your subscription[optional]',
                            validator: (value) {
                              if (value != '') {
                                return null;
                              } else {
                                return "Count cannot be empty!";
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  Obx(
                    () => Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: NormalButtonWidget(
                          loading: _planController.isLoading.value,
                          buttonText: 'Create Link',
                          width: double.infinity,
                          onpressed: () {
                            if (_formKey.currentState!.validate()) {
                              var startDate = DateTime.parse(_immediatesubTime.text).toUtc();
                              var lastDate = DateTime.parse(_subDateController.text).toUtc();
                              var realStart = DateFormat("yyyy-MM-dd HH:mm:ss").format(startDate);
                              var realEnd = DateFormat("yyyy-MM-dd HH:mm:ss").format(lastDate);
                              realStart = realStart.replaceAll(" ", "T");
                              realEnd = realEnd.replaceAll(" ", "T");

                              _planController.createSubscription(
                                terms,
                                selectedCustomerId ?? "",
                                linkExpire,
                                realEnd + ".000Z",
                                notifyCustomer,
                                plansModel.planId ?? "",
                                _note.text,
                                realStart + ".000Z",
                                int.parse(_totalCount.text),
                              );
                            }
                          }),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}

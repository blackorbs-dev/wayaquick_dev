import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/plan_subscriptions/controller/plan_controller.dart';

import '../../../core/Theme/app_color.dart';
import '../../../constants/dark_mode_helper.dart';

class CreateNewPlan extends StatefulWidget {
  const CreateNewPlan({Key? key}) : super(key: key);

  @override
  State<CreateNewPlan> createState() => _CreateNewPlanState();
}

class _CreateNewPlanState extends State<CreateNewPlan> {
  String? selectedValue;
  var amount = 100;
  final _planController = Get.find<PlanController>();

  final TextEditingController _planName = TextEditingController();
  final TextEditingController _planDescription = TextEditingController();
  final TextEditingController _planAmount = TextEditingController();
  final TextEditingController _planCount = TextEditingController();
  final TextEditingController _interval = TextEditingController();

  void getPlans() {
    _planName.text = _planController.plans.planId ?? '';
  }

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _planController.getAllPlans();
      getPlans();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _planController.isCreatePlanLoading.value,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Create New Payment link',
              style:
                  Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18, color: getAppColor(Colors.white)),
            ),
            foregroundColor: getAppColor(Colors.white),
            backgroundColor: Theme.of(context).primaryColor,
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Create New Plan',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontSize: 20, color: getAppColor(Colors.black)),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    LabelTextFormField(
                      labelstyle: Theme.of(context).textTheme.displaySmall,
                      labelText: 'Plan Name',
                      controller: _planName,
                      hintText: 'Name your plan',
                      validator: (value) {
                        if (value != '') {
                          return null;
                        } else {
                          return "Plan name cannot be empty!";
                        }
                      },
                    ),
                    //const SizedBox(height: 20,),
                    LabelTextFormField(
                      labelstyle: Theme.of(context).textTheme.displaySmall,
                      labelText: 'Plan Description',
                      hintText: 'Optional',
                      controller: _planDescription,
                      validator: (value) {
                        if (value != '') {
                          return null;
                        } else {
                          return "Plan description cannot be empty!";
                        }
                      },
                    ),
                    Text(
                      'The plan name and plan description will appear on the invoice as entered above',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Plan Amount',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                color: const Color.fromRGBO(130, 130, 130, 1),
                                width: 0.5,
                              )),
                          child: const Center(child: Text('NGN')),
                          height: 48,
                          width: 60,
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          child: LabelTextFormField(
                            controller: _planAmount,
                            hintText: 'Enter Amount customer will pay',
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              CurrencyTextInputFormatter.currency(name: 'NGN', symbol: '', locale: 'en_NG')
                            ],
                            validator: (value) {
                              if (value != '') {
                                return null;
                              } else {
                                return "Amount cannot be empty!";
                              }
                            },
                          ),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Container(
                          child: const Center(child: Text('per unit')),
                          height: 48,
                          width: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: const Color.fromRGBO(130, 130, 130, 1),
                              width: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Minimum Plan amount is NGN 100',
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 12),
                      ),
                    ),
                    // const Text(
                    //     'Minimum Plan amount is NGN 100'),
                    const SizedBox(
                      height: 10,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Interval',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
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
                      // searchController: _interval,
                      hint: Text(
                        'Choose Plan Interval',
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
                      items: intervalType
                          .map((item) => DropdownMenuItem<String>(
                                value: item.toString(),
                                child: Text(
                                  item.toString(),
                                  style: const TextStyle(
                                    fontSize: 14,
                                  ),
                                ),
                              ))
                          .toList(),
                      validator: (value) {
                        if (value == null) {
                          return 'Please select a plan type';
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
                      labelstyle: Theme.of(context).textTheme.displaySmall,
                      labelText: 'Number of times to charge a subscriber?',
                      hintText: 'Set limit',
                      controller: _planCount,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value != '') {
                          return null;
                        } else {
                          return "Count cannot be empty!";
                        }
                      },
                    ),
                    Text(
                      'The fixed number of time you want this transaction to run for. Leave empty to charge subscriber indefinitely',
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 14, color: Colors.grey),
                    ),

                    const SizedBox(
                      height: 30,
                    ),
                    Obx(
                      () => NormalButtonWidget(
                          loading: _planController.isLoading.value,
                          buttonText: 'Create Link',
                          width: double.infinity,
                          onpressed: () {
                            if (_formKey.currentState!.validate()) {
                              _planController.createPlan(
                                _planName.text,
                                _planDescription.text,
                                _planAmount.text.replaceAll(',', '').split('.').first,
                                selectedValue.toString(),
                                _planCount.text,
                              );
                            }
                          }),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

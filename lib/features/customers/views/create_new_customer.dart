import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/customers/controller/customer_controller.dart';

import '../../../constants/dark_mode_helper.dart';

class CreateNewCustomer extends StatefulWidget {
  const CreateNewCustomer({super.key});

  @override
  State<CreateNewCustomer> createState() => _CreateNewCustomerState();
}

class _CreateNewCustomerState extends State<CreateNewCustomer> {
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _emailAddressController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();

  final _customerController = Get.put(CustomerController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _customerController.isCreateCustomerLoading.value,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: const Text('Create New Customer'),
            foregroundColor: getAppColor(Colors.white),
            elevation: 1,
            backgroundColor: primaryColor,
          ),
          body: Padding(
            padding: const EdgeInsets.all(15),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    LabelTextFormField(
                      controller: _firstNameController,
                      hintText: 'Richard',
                      labelText: 'First Name',
                      labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                      validator: (value) {
                        if (value == '') {
                          return 'First name is required!';
                        } else {
                          return null;
                        }
                      },
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    LabelTextFormField(
                      controller: _lastNameController,
                      hintText: 'Cephas',
                      labelText: 'Last Name',
                      labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                      validator: (value) {
                        if (value == '') {
                          return 'Last name is required!';
                        } else {
                          return null;
                        }
                      },
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    LabelTextFormField(
                        controller: _emailAddressController,
                        hintText: 'richard@example.com',
                        labelText: 'Email Address',
                        labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                        validator: (value) {
                          return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                  .hasMatch(value!)
                              ? null
                              : "Enter a valid email address";
                        },
                        keyboardType: TextInputType.emailAddress),
                    Align(
                      alignment: Alignment.topLeft,
                      child: RichText(
                        text: TextSpan(
                            style: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                            text: 'Phone Number',
                            children: const [
                              TextSpan(text: ' *', style: TextStyle(color: Colors.red)),
                            ]),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    LabelTextFormField(
                      keyboardType: TextInputType.number,
                      maxLength: 11,
                      controller: _phoneNumberController,
                      validator: (value) {
                        if (value == '') {
                          return 'phone number cannot be empty';
                        } else if (value!.length < 11) {
                          return 'Enter correct phone number';
                        } else {
                          return null;
                        }
                      },
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                    BtnElevated(
                        isLoading: _customerController.isCreateCustomerLoading.value,
                        child: const Text('Create Customer'),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            _customerController.createNewCustomer(_firstNameController.text, _lastNameController.text,
                                _emailAddressController.text, _phoneNumberController.text);
                          }
                        }),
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

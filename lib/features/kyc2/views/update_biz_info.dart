import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/dark_mode_helper.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';

import '../../../core/helpers/dimensions.dart';
import '../../../core/helpers/functions.dart';
import '../../../core/helpers/inputer.dart';
import '../../../core/network/base_controller.dart';
import '../../auth/controller/auth_controller.dart';
import 'bvn/bvn_verfifcation_success.dart';

class UpdateBizInfo extends StatefulWidget {
  const UpdateBizInfo({super.key});

  @override
  State<UpdateBizInfo> createState() => _UpdateBizInfoState();
}

class _UpdateBizInfoState extends State<UpdateBizInfo> with BaseController {
  final labelStyle = TextStyle(color: getAppColor(Colors.black));

  final _formKey = GlobalKey<FormState>();

  final contactAddress = TextEditingController();
  final contactEmail = TextEditingController();
  final contactName = TextEditingController();

  final companyAddress = TextEditingController();
  final companyEmail = TextEditingController();
  final companyPhone = TextEditingController();
  final contactRole = TextEditingController();
  final regDate = TextEditingController();

  String? companytype;
  final _bizRegDateController = TextEditingController();
  final bBusinessNameController = TextEditingController();
  final cacNumberController = TextEditingController();
  final bBusinessEmailController = TextEditingController();
  final bBusinessPhoneNumberController = TextEditingController();

  final _authController = Get.find<WayaQuickAuthController>();
  final _kycontroller = Get.find<KYCController>();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _kycontroller.isLoading.value,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: true,
            centerTitle: true,
            title: const Text('Cac Business Registration'),
            foregroundColor: Colors.white,
            elevation: 1,
            backgroundColor: primaryColor,
          ),
          body: Padding(
            padding: const EdgeInsets.all(15),
            child: ListView(
              children: [
                Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Cac Business Registration',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      fieldLabel('Company type', true),
                      DropdownButtonFormField2(
                        // barrierColor: Colors.green,
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: const EdgeInsets.all(12),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color.fromRGBO(130, 130, 130, 1),
                              width: 0.5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color.fromRGBO(130, 130, 130, 1),
                              width: 0.5,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(color: Colors.red, width: 1),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color.fromRGBO(130, 130, 130, 1),
                              width: 0.5,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color.fromRGBO(130, 130, 130, 1),
                              width: 0.5,
                            ),
                          ),
                        ),
                        isExpanded: true,
                        hint: Text(
                          'Select company type',
                          style: TextStyle(color: getAppColor(Colors.black45)),
                        ),
                        /*    icon: const Icon(
                          Icons.arrow_drop_down,
                        ),
                        iconSize: 30,
                        style: TextStyle(color: getAppColor(Colors.black)),
                        buttonHeight: 50,
                        buttonPadding: const EdgeInsets.only(left: 0, right: 5),
                        dropdownDecoration: BoxDecoration(
                          color: getAppColor(Colors.white),
                          borderRadius: BorderRadius.circular(10),
                        ), */
                        items: ['RC', 'BN', 'IT']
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
                            return 'Please select a business type';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          setState(() {
                            companytype = value;
                            bBusinessNameController.text = '';
                            _bizRegDateController.text = '';
                          });
                        },
                        onSaved: (value) {
                          setState(() {
                            companytype = value;
                          });
                        },
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      LabelTextFormField(
                        radius: 8,
                        labelText: "Enter CAC Register No",
                        hintText: '',
                        labelstyle: TextStyle(
                            // fontSize: 14,
                            // fontWeight: FontWeight.w500,
                            color: getAppColor(Colors.black)),
                        noBorder: false,
                        controller: cacNumberController,
                        suffix: GestureDetector(
                          onTap: () async {
                            if (companytype == null || companytype!.isEmpty) {
                              handleError('Company type cannot be empty');
                            } else {
                              String url = "CAC?companyType=${companytype ?? ''}&regNo=${cacNumberController.text}";

                              final result = await _authController.verfiyDocument2(query: url);
                              if (result != null) {
                                setState(() {
                                  bBusinessNameController.text = result.name!;
                                  String formattedDate = DateFormat('yyyy-MM-dd').format(result.dateCreated!);
                                  _bizRegDateController.text = formattedDate;
                                });
                              }
                            }
                          },
                          child: Text(
                            'Click to verify',
                            style: TextStyle(color: primaryColor),
                          ),
                        ),
                        // keyboardType:
                        //     const TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (value) {
                          if (value == '') {
                            return "Field cannot be empty";
                          } else {
                            return null;
                          }
                        },
                        onChanged: (value) async {},
                      ),
                      LabelTextFormField(
                        labelText: "Business Name",
                        hintText: '',
                        labelstyle: labelStyle,
                        noBorder: false,
                        controller: bBusinessNameController,
                        validator: (value) {
                          if (value != '') {
                            return null;
                          } else {
                            return "Business name cannot be empty";
                          }
                        },
                        counterText: '',
                        inputFormatters: [AlphabetSpaceTextInputFormatter()],
                      ),
                      LabelTextFormField(
                        labelText: "Business Address",
                        hintText: '',
                        labelstyle: labelStyle,
                        noBorder: false,
                        controller: companyAddress,
                        validator: (value) {
                          if (value == '') {
                            return "Field cannot be empty";
                          } else {
                            return null;
                          }
                        },
                        onChanged: (value) async {},
                      ),
                      LabelTextFormField(
                        readOnly: true,
                        labelText: "Business Registration Date",
                        hintText: '',
                        labelstyle: labelStyle,
                        noBorder: false,
                        controller: regDate,
                        validator: (value) {
                          if (value == '') {
                            return "Field cannot be empty";
                          } else {
                            return null;
                          }
                        },
                        onTap: () async {
                          final today = DateTime.now();
                          DateTime? pickedDate = await showDatePicker(
                            builder: (context, child) {
                              return Theme(
                                data: Theme.of(context).copyWith(
                                  textTheme: const TextTheme(
                                    bodyLarge: TextStyle(fontSize: 10.0),
                                  ),
                                  colorScheme: ColorScheme.light(
                                    primary: primaryColor, // header background color
                                    onPrimary: Colors.black, // header text color
                                    onSurface: Colors.black, // body text color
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
                            firstDate: DateTime(1900),
                            //DateTime.now() - not to allow to choose before today.
                            lastDate: DateTime.now(),
                          );

                          if (pickedDate != null) {
                            String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);

                            setState(() {
                              regDate.text = formattedDate; //set output date to TextField value.
                            });
                          } else {}
                        },
                      ),
                      LabelTextFormField(
                        labelText: "Business Email Address",
                        hintText: '',
                        labelstyle: labelStyle,
                        noBorder: false,
                        controller: bBusinessEmailController,
                        validator: (val) {
                          return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                  .hasMatch(val!)
                              ? null
                              : "Enter a valid email address";
                        },
                        keyboardType: TextInputType.emailAddress,
                      ),
                      LabelTextFormField(
                        hintText: '',
                        labelstyle: labelStyle,
                        noBorder: false,
                        labelText: "Business Phone Number",
                        controller: bBusinessPhoneNumberController,
                        maxLength: 11,
                        validator: (value) => value!.length == 11 ? null : "Phone number must be 11 digits",
                        keyboardType: TextInputType.phone,
                      ),
                      LabelTextFormField(
                        labelText: "Contact Name",
                        hintText: '',
                        labelstyle: labelStyle,
                        noBorder: false,
                        controller: contactName,
                        validator: (value) {
                          if (value == '') {
                            return "Field cannot be empty";
                          } else {
                            return null;
                          }
                        },
                        onChanged: (value) async {},
                      ),
                      LabelTextFormField(
                        labelText: "Contact person email",
                        hintText: '',
                        labelstyle: labelStyle,
                        noBorder: false,
                        controller: contactEmail,
                        validator: (value) {
                          if (value == '') {
                            return "Field cannot be empty";
                          } else {
                            return null;
                          }
                        },
                        onChanged: (value) async {},
                      ),
                      LabelTextFormField(
                        labelText: "Contact person address",
                        hintText: '',
                        labelstyle: labelStyle,
                        noBorder: false,
                        controller: contactAddress,
                        validator: (value) {
                          if (value == '') {
                            return "Field cannot be empty";
                          } else {
                            return null;
                          }
                        },
                        onChanged: (value) async {},
                      ),
                      LabelTextFormField(
                        labelText: "Contact Designation",
                        hintText: '',
                        labelstyle: labelStyle,
                        noBorder: false,
                        controller: contactRole,
                        validator: (value) {
                          if (value == '') {
                            return "Field cannot be empty";
                          } else {
                            return null;
                          }
                        },
                        onChanged: (value) async {},
                      ),
                      SizedBox(
                        height: size4.h,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            Map<String, dynamic> data = {};
                            data['contactPersonAddress'] = contactAddress.text;
                            data['contactPersonEmail'] = contactEmail.text;
                            data['contactPersonName'] = contactName.text;
                            data['companyAddress'] = companyAddress.text;
                            data['companyEmail'] = companyEmail.text;
                            data['companyPhone'] = companyPhone.text;
                            data['cac'] = cacNumberController.text;
                            data['companyType'] = companytype;
                            data['designationOfContactPerson'] = contactRole.text;
                            data['incorporationDate'] = regDate.text;
                            Navigator.pop(context);
                            _kycontroller.createKyc(data, onSuccess);
                            print(data);
                            // Navigator.pop(context);
                          }
                        },
                        child: const Text('Submit'),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  onSuccess() {
    Get.to(() => const BVNVerificationSuccess());
  }
}

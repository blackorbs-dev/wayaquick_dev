// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, avoid_print, body_might_complete_normally_nullable

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:freshchat_sdk/freshchat_sdk.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/bottom_sheet.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/model/bvn_check_model.dart';
import 'package:wayaquick/features/auth/views/email_verification_modal.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';

import '../../../constants/dark_mode_helper.dart';
import '../../settings/views/support.dart';
import 'login.dart';

class RegistrationScreenTwo extends StatefulWidget {
  const RegistrationScreenTwo(
      {Key? key,
      required this.businessName,
      required this.businessEmail,
      required this.orgPhoneNumber,
      required this.businessType,
      required this.officeAddress,
      this.bizRegDate,
      this.cacRegNo,
      required this.cacAccount})
      : super(key: key);

  final String businessName;
  final String businessEmail;
  final String orgPhoneNumber;
  final String businessType;
  final String? bizRegDate;
  final String officeAddress;
  final String? cacRegNo;
  final bool cacAccount;

  @override
  State<RegistrationScreenTwo> createState() => _RegistrationScreenTwoState();
}

class _RegistrationScreenTwoState extends State<RegistrationScreenTwo> {
  String? selectedDate;
  String? selectedGender;
  String? phoneNumber;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  // final TextEditingController _personalEmailController = TextEditingController();
  final TextEditingController _personalPhoneNumberController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final _authController = Get.find<WayaQuickAuthController>();
  final _kycController = Get.put(KYCController());

  String? selectedState;

  @override
  void initState() {
    populateUserDetails();
    super.initState();
  }

  void populateUserDetails() {
    AuthBvnCheckData? bvnDetails = _kycController.authBvnDetails?.data;
    _firstNameController.text = bvnDetails?.firstName ?? '';
    _lastNameController.text = bvnDetails?.lastName ?? '';
    selectedGender = bvnDetails?.gender?.toUpperCase() ?? '';
    _authController.personalEmailController.text = bvnDetails?.email ?? '';
    _personalPhoneNumberController.text = bvnDetails?.phoneNumber1 ?? '';
    _dobController.text = bvnDetails?.dateOfBirth ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: getAppColor(Colors.white),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: getAppColor(Colors.white),
        foregroundColor: getAppColor(Colors.black),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0, top: 20),
            child: Text(
              '2/3',
              style: TextStyle(fontSize: 18),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
                child: Column(
                  children: [
                    Flexible(
                      child: ListView(
                        children: [
                          Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                CustomSvg(
                                  assetName: wayaQuickLogo,
                                  height: 46,
                                  width: 80,
                                ),
                                const SizedBox(
                                  height: 40,
                                ),
                                Text(
                                  'Register',
                                  style: TextStyle(
                                    color: getAppColor(Colors.black),
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(
                                  height: 40,
                                ),
                                LabelTextFormField(
                                  labelText: 'First Name',
                                  controller: _firstNameController,
                                  readOnly: true,
                                  validator: (value) {
                                    if (value != '') {
                                      return null;
                                    } else {
                                      return "First name cannot be empty";
                                    }
                                  },
                                ),
                                LabelTextFormField(
                                  labelText: 'Last Name',
                                  controller: _lastNameController,
                                  readOnly: true,
                                  validator: (value) {
                                    if (value != '') {
                                      return null;
                                    } else {
                                      return "Last name cannot be empty";
                                    }
                                  },
                                ),
                                LabelTextFormField(
                                  labelText: 'Personal Email Address',
                                  readOnly: true,
                                  controller: _authController.personalEmailController,
                                  validator: (val) {
                                    return RegExp(
                                                r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                            .hasMatch(val!)
                                        ? null
                                        : "Enter a valid email address";
                                  },
                                  keyboardType: TextInputType.emailAddress,
                                ),
                                if (_authController.personalEmailController.text.isEmpty)
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: InkWell(
                                      onTap: () {
                                        showModalSheet(context: context, widget: const EmailVerificationSheetContent());
                                      },
                                      child: const Text(
                                        'Add and verify email',
                                        style: TextStyle(
                                          fontStyle: FontStyle.italic,
                                          color: AppColors.primary,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ),
                                  ),
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: RichText(
                                    text: TextSpan(
                                        style: const TextStyle(color: Color.fromRGBO(130, 130, 130, 1)),
                                        text: 'Personal phone number',
                                        children: const [
                                          TextSpan(text: ' *', style: TextStyle(color: Colors.red)),
                                        ]),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          border: Border.all(
                                            color: Color.fromRGBO(130, 130, 130, 1),
                                          )),
                                      width: 75,
                                      height: 49,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: [
                                          Image.asset(
                                            nigeriaFlagPng,
                                            //  'assets/images/nigeria_flag.png',
                                            height: 16,
                                            width: 24,
                                            fit: BoxFit.fill,
                                          ),
                                          Text('+234')
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                        child: LabelTextFormField(
                                      readOnly: true,
                                      controller: _personalPhoneNumberController,
                                      maxLength: 11,
                                      validator: (value) {
                                        if (value == '') {
                                          return 'phone number cannot be empty';
                                        } else if (value!.length != 11) {
                                          return 'Enter correct phone number';
                                        } else {
                                          return null;
                                        }
                                      },
                                      keyboardType: TextInputType.number,
                                    ))
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                          style: const TextStyle(color: Color.fromRGBO(130, 130, 130, 1)),
                                          text: 'Gender',
                                          children: const [
                                            TextSpan(text: ' *', style: TextStyle(color: Colors.red)),
                                          ]),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    DropdownButtonFormField2(
                                      // focusColor: kPrimaryColor,
                                      decoration: InputDecoration(
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(5),
                                          borderSide: const BorderSide(
                                            color: Color.fromRGBO(130, 130, 130, 1),
                                            width: 0.5,
                                          ),
                                        ),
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
                                      hint: Text(
                                        'Select Your gender',
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      /*  icon: Icon(
                                        Icons.arrow_drop_down,
                                        color: getAppColor(Colors.black45),
                                      ),
                                      iconSize: 30,
                                      style: TextStyle(color: getAppColor(Colors.black)),
                                      buttonHeight: 50,
                                      buttonPadding: const EdgeInsets.only(
                                          left: 20, right: 10),
                                      dropdownDecoration: BoxDecoration(
                                        color: getAppColor(Colors.white),
                                        borderRadius: BorderRadius.circular(15),
                                      ), */
                                      items: ['MALE', 'FEMALE']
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
                                          return 'Please select your gender.';
                                        }
                                      },
                                      onChanged: (value) {
                                        selectedGender = value.toString();
                                      },
                                      onSaved: (value) {
                                        selectedGender = value.toString();
                                      },
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    )
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                          style: const TextStyle(color: Color.fromRGBO(130, 130, 130, 1)),
                                          text: 'State',
                                          children: const [
                                            TextSpan(text: ' *', style: TextStyle(color: Colors.red)),
                                          ]),
                                    ),
                                    SizedBox(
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
                                        'Select Your State',
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      /*  icon: Icon(
                                        Icons.arrow_drop_down,
                                        color: getAppColor(Colors.black45),
                                      ),
                                      iconSize: 30,
                                      style: TextStyle(color: getAppColor(Colors.black)),
                                      buttonHeight: 50,
                                      buttonPadding: const EdgeInsets.only(
                                          left: 20, right: 10),
                                      dropdownDecoration: BoxDecoration(
                                        color: getAppColor(Colors.white),
                                        borderRadius: BorderRadius.circular(15),
                                      ), */
                                      items: nigeriaStates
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
                                          return 'Please select state.';
                                        }
                                        return null;
                                      },
                                      onChanged: (value) {
                                        selectedState = value.toString();
                                      },
                                      onSaved: (value) {
                                        selectedState = value.toString();
                                      },
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    )
                                  ],
                                ),
                                LabelTextFormField(
                                  hintText: 'Date of Birth',
                                  labelText: 'Date of Birth',
                                  readOnly: true,
                                  controller: _dobController,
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
                                              colorScheme: const ColorScheme.light(
                                                primary: kPrimaryColor, // header background color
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
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate:
                                            DateTime(1920), //DateTime.now() - not to allow to choose before today.
                                        lastDate: DateTime.now());

                                    if (pickedDate != null) {
                                      print(pickedDate); //pickedDate output format => 2021-03-10 00:00:00.000
                                      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
                                      print(formattedDate);

                                      setState(() {
                                        _dobController.text = formattedDate; //set output date to TextField value.
                                      });
                                    } else {
                                      print("Date is not selected");
                                    }
                                  },
                                ),
                                LabelTextFormField(
                                  labelText: 'City',
                                  controller: _cityController,
                                  validator: (value) {
                                    if (value != '') {
                                      return null;
                                    } else {
                                      return "city cannot be empty";
                                    }
                                  },
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    NormalButtonWidget(
                        buttonText: 'Next',
                        width: double.infinity,
                        onpressed: () {
                          if (_formKey.currentState!.validate()) {
                            // RegistrationModel _model = RegistrationModel(
                            //     dateOfBirth: _dobController.text,
                            //     gender: selectedGender,
                            //     businessType: widget.businessType,
                            //     orgEmail: widget.businessEmail,
                            //     orgName: widget.businessName,
                            //     orgPhone: widget.orgPhoneNumber,
                            //     surname: _lastNameController.text,
                            //     firstName: _firstNameController.text,
                            //     email: _authController.personalEmailController.text,
                            //     phoneNumber: '234${_personalPhoneNumberController.text}',
                            //     officeAddress: widget.officeAddress,
                            //     state: selectedState,
                            //     city: _cityController.text,
                            //     orgType: widget.businessType,
                            //     cacAccount: widget.cacAccount);

                            // Get.to(() => RegistrationScreenThree(
                            //       regModel: _model,
                            //     ));
                          }
                        }),
                    SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: Hero(
        tag: 'support',
        child: Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(180),
              color: kPrimaryColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 8, right: 10, left: 10),
              child: InkWell(
                onTap: () {
                  Get.bottomSheet(
                      SupportBottomSheet(
                        onFirstTap: () {
                          Freshchat.showConversations();
                        },
                        onSecondTap: () async {
                          var phone = "tel:+23413300359";
                          Uri uri = Uri.parse(phone);
                          if (await canLaunchUrl(uri)) {
                            launchUrl(uri);
                          }
                        },
                        onThirdTap: () {
                          // const url =
                          //     "https://wayalinks.freshdesk.com/support/home";
                          // var encoded = Uri.encodeFull(url);
                          // _authController.launchURL(encoded);
                          Get.to(() => const TicketSupport());
                        },
                      ),
                      isScrollControlled: true);
                  //
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.contact_support_rounded, size: 20, color: getAppColor(Colors.white)),
                    const SizedBox(width: 4),
                    Text(
                      'Support',
                      style: TextStyle(
                        color: getAppColor(Colors.white),
                        fontWeight: FontWeight.normal,
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.center,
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

// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, body_might_complete_normally_nullable, prefer_typing_uninitialized_variables, avoid_init_to_null

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_custom_tabs/flutter_custom_tabs.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshchat_sdk/freshchat_sdk.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/inputer.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/views/login.dart';
import 'package:wayaquick/features/auth/views/register_two.dart';

import '../../../constants/dark_mode_helper.dart';
import '../../settings/views/support.dart';

class RegistrationScreenOne extends StatefulWidget {
  const RegistrationScreenOne({Key? key}) : super(key: key);

  @override
  State<RegistrationScreenOne> createState() => _RegistrationScreenOneState();
}

class _RegistrationScreenOneState extends State<RegistrationScreenOne> {
  String? selectedBusinessType;
  String? selectedBusinessCategory;
  final TextEditingController bBusinessEmailController = TextEditingController();
  final TextEditingController bBusinessPhoneNumberController = TextEditingController();
  final bBusinessNameController = TextEditingController();

  final TextEditingController _officeAddressController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final authController = Get.find<WayaQuickAuthController>();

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
              '1/3',
              style: TextStyle(fontSize: 18),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
              child: Form(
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
                    Column(
                      children: [
                        fieldLabel('Business Type', true),
                        SizedBox(
                          height: 4,
                        ),
                        DropdownButtonFormField2(
                          // barrierColor: Colors.green,
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.all(12),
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
                              borderSide: BorderSide(color: Colors.red, width: 1),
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
                            'Select your business type',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          /*   icon: const Icon(
                            Icons.arrow_drop_down,
                            color: Colors.black45,
                          ),
                          iconSize: 30,
                          style: TextStyle(color: getAppColor(Colors.black)),
                          buttonHeight: 50,
                          buttonPadding:
                              const EdgeInsets.only(left: 0, right: 5),
                          dropdownDecoration: BoxDecoration(
                            color: getAppColor(Colors.white),
                            borderRadius: BorderRadius.circular(10),
                          ), */
                          items: ['CAC Registered Business', 'Non Registered Business']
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
                              selectedBusinessType = value.toString();
                              bBusinessNameController.text = '';
                            });
                          },
                          onSaved: (value) {
                            setState(() {
                              selectedBusinessType = value.toString();
                            });
                          },
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        SizedBox(
                          height: size4.h,
                        ),
                        LabelTextFormField(
                          labelText: 'Business Name',
                          controller: bBusinessNameController,
                          validator: (value) {
                            if (value != '') {
                              return null;
                            } else {
                              return "Business name cannot be empty";
                            }
                          },
                          inputFormatters: [AlphabetSpaceTextInputFormatter()],
                        ),
                        SizedBox(
                          height: size4.h,
                        ),
                      ],
                    ),
                    LabelTextFormField(
                        labelText: 'Business Email',
                        controller: bBusinessEmailController,
                        validator: (val) {
                          return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                  .hasMatch(val!)
                              ? null
                              : "Enter a valid email address";
                        },
                        keyboardType: TextInputType.emailAddress),
                    Align(
                      alignment: Alignment.topLeft,
                      child: RichText(
                        text: TextSpan(
                            style: const TextStyle(color: Color.fromRGBO(130, 130, 130, 1)),
                            text: 'Business phone number',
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
                                width: 0.5,
                                color: Color.fromRGBO(130, 130, 130, 1),
                              )),
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          height: 49,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Image.asset(
                                nigeriaFlagPng,
                                //'assets/images/nigeria_flag.png',
                                height: 16,
                                width: 24,
                                fit: BoxFit.fill,
                              ),
                              SizedBox(
                                width: 5,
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
                          keyboardType: TextInputType.number,
                          maxLength: 10,
                          controller: bBusinessPhoneNumberController,
                          validator: (value) {
                            if (value == '') {
                              return 'phone number cannot be empty';
                            } else if (value!.length < 10) {
                              return 'Enter correct phone number';
                            } else {
                              return null;
                            }
                          },
                        ))
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                              style: const TextStyle(color: Color.fromRGBO(130, 130, 130, 1)),
                              text: 'Business Category',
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
                          hint: Text(
                            'Select your business Category',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          /*  icon: Icon(
                            Icons.arrow_drop_down,
                            color: getAppColor(Colors.black45),
                          ),
                          iconSize: 30,
                          style: TextStyle(color: getAppColor(Colors.black)),
                          buttonHeight: 50,
                          buttonPadding:
                              const EdgeInsets.only(left: 20, right: 10),
                          dropdownDecoration: BoxDecoration(
                            color: getAppColor(Colors.white),
                            borderRadius: BorderRadius.circular(15),
                          ), */
                          items: businesstype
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
                              return 'Please select a business category';
                            }
                          },
                          onChanged: (value) {
                            selectedBusinessCategory = value.toString();
                          },
                          onSaved: (value) {
                            selectedBusinessCategory = value.toString();
                          },
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        LabelTextFormField(
                          labelText: 'Office Address',
                          controller: _officeAddressController,
                          validator: (value) {
                            if (value != '') {
                              return null;
                            } else {
                              return "office address cannot be empty";
                            }
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    NormalButtonWidget(
                        buttonText: 'Next',
                        width: double.infinity,
                        onpressed: () {
                          if (_formKey.currentState!.validate()) {
                            Get.to(() => RegistrationScreenTwo(
                                  businessEmail: bBusinessEmailController.text,
                                  businessName: bBusinessNameController.text,
                                  businessType: selectedBusinessCategory!,
                                  orgPhoneNumber: '234${bBusinessPhoneNumberController.text}',
                                  officeAddress: _officeAddressController.text,
                                  cacAccount: selectedBusinessType == 'CAC Registered Business' ? true : false,
                                ));
                          }
                        }),
                    SizedBox(
                      height: 30,
                    ),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          Get.to(() => Login());
                        },
                        child: RichText(
                          text: TextSpan(
                            text: 'Already have an account?',
                            style: TextStyle(color: kOnboardingColor2, fontSize: 15),
                            children: <TextSpan>[
                              TextSpan(
                                  text: ' Login',
                                  style: TextStyle(
                                      decoration: TextDecoration.underline, color: kPrimaryColor, fontSize: 15))
                            ],
                          ),
                        ),
                      ),
                    )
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
                          if (await url_launcher.canLaunchUrl(uri)) {
                            url_launcher.launchUrl(uri);
                          }
                        },
                        onThirdTap: () {
                          // const url =
                          //     "https://wayalinks.freshdesk.com/support/home";
                          // var encoded = Uri.encodeFull(url);
                          // launchURL(encoded);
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

  void launchURL(String url) async {
    try {
      // await launch(
      //   url,
      //   customTabsOption: CustomTabsOption(
      //     toolbarColor: getAppColor(AppColors.primary),
      //     enableDefaultShare: true,
      //     enableUrlBarHiding: true,
      //     showPageTitle: true,
      //   ),
      //   safariVCOption: SafariViewControllerOption(
      //     preferredBarTintColor: getAppColor(AppColors.primary),
      //     preferredControlTintColor: getAppColor(Colors.white),
      //     barCollapsingEnabled: true,
      //     entersReaderIfAvailable: false,
      //     dismissButtonStyle: SafariViewControllerDismissButtonStyle.close,
      //   ),
      // );
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}

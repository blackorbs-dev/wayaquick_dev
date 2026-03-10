// ignore_for_file: implementation_imports, unnecessary_import

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/network/base_client.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/core/widgets/bottow_navbar.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc2/views/kyc_info.dart';
import 'package:wayaquick/features/kyc2/views/kyc_info2.dart';
import 'package:wayaquick/features/kyc2/views/tier3/tier_3_kyc.dart';
import 'package:wayaquick/features/kyc2/views/tier4/tier4_cac.dart';

import '../../../core/helpers/dimensions.dart';
import '../../../core/helpers/functions.dart';
import '../../../core/helpers/inputer.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../kyc2/views/kyc_tier1_info.dart';

class ManageKYC extends StatefulWidget {
  const ManageKYC({super.key});

  @override
  State<ManageKYC> createState() => _ManageKYCState();
}

class _ManageKYCState extends State<ManageKYC> with BaseController {
  final _authController = Get.find<WayaQuickAuthController>();
  final _kycontroller = Get.find<KYCController>();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (_authController.profileSubscription.cacAccount!) {
        _kycontroller.fetchCorporateKycStatus(onError: () {}, onEmptyList: onEmptyList);
        _kycontroller.getTier1RequirementsStatus(onError: () {});
      } else {
       // _kycontroller.fetchKycStatus();
      }
    });
  }

  onEmptyList() {
    if (mounted) {
      _openDialog();
    }
  }

  bool get isCac => _authController.profileSubscription.cacAccount!;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        Get.offAll(() => const BottomBar());

        return Future.value(false);
      },
      child: Obx(
        () => BlurryModalProgressHUD(
          inAsyncCall: _kycontroller.isLoading.value,
          child: Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: true,
              centerTitle: true,
              title: const Text('Upgrade KYC level '),
              foregroundColor: Colors.white,
              elevation: 1,
              backgroundColor: primaryColor,
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Column(
                children: [
                  Flexible(
                    child: ListView(
                      children: [
                        manageKycTile(
                          title: 'Tier 1',
                          subtitle: 'Phone & Email Verification',
                          onpressed: () {
                            if (isCac && _kycontroller.corporateKycModel.isEmpty) {
                              _openDialog();
                            } else {
                              Get.to(KycTier1Info(
                                isVerified: isCac ? bizlevel1Kyc() : level1Kyc(),
                                dailyCount: '0',
                                dailyLimit: '0',
                                singleLimit: '0',
                                // dailyCount: isCac
                                //     ? _kycontroller.tier1!.kycTier!
                                //         .dailyTransactionLimitCount
                                //         .toString()
                                //     : _kycontroller.userKycModel!.tier1[0]
                                //         .dailyTransactionLimitCount
                                //         .toString(),
                                // dailyLimit: isCac
                                //     ? _kycontroller
                                //         .tier1!.kycTier!.dailyTransactionLimit
                                //         .toString()
                                //     : _kycontroller.userKycModel!.tier1[0]
                                //         .dailyTransactionLimit
                                //         .toString(),
                                // singleLimit: isCac
                                //     ? _kycontroller
                                //         .tier1!.kycTier!.singleTransactionLimit
                                //         .toString()
                                //     : _kycontroller.userKycModel!.tier1[0]
                                //         .singleTransactionLimit
                                //         .toString(),
                              ));
                            }
                          },
                          // isVerified: true
                          isVerified: isCac ? bizlevel1Kyc() : level1Kyc(),
                        ),
                        manageKycTile(
                          title: 'Tier 2',
                          subtitle: "BVN Verification",
                          onpressed: () {
                            Get.to(() => KycInfo(
                                  dailyCount: isCac
                                      ? _kycontroller.tier2 == null
                                          ? '0'
                                          : _kycontroller.tier2!.kycTier!.dailyTransactionLimitCount.toString()
                                      : _kycontroller.userKycModel!.tier2[0].dailyTransactionLimitCount.toString(),
                                  dailyLimit: isCac
                                      ? _kycontroller.tier2 == null
                                          ? '0'
                                          : _kycontroller.tier2!.kycTier!.dailyTransactionLimit.toString()
                                      : _kycontroller.userKycModel!.tier2[0].dailyTransactionLimit.toString(),
                                  singleLimit: isCac
                                      ? _kycontroller.tier2 == null
                                          ? '0'
                                          : _kycontroller.tier2!.kycTier!.singleTransactionLimit.toString()
                                      : _kycontroller.userKycModel!.tier2[0].singleTransactionLimit.toString(),
                                  tier: '2',
                                  name: 'BVN Verification',
                                  isVerified: isCac ? bizlevel2Kyc() : level2Kyc(),
                                  onpressed: () {
                                    if (isCac ? bizlevel1Kyc() : level1Kyc()) {
                                      _kycontroller.kycBvnLink();
                                    } else {
                                      showSnackBar(content: 'You need to complete Tier Level 1 first');
                                    }
                                  },
                                ));
                          },
                          isVerified: isCac ? bizlevel2Kyc() : level2Kyc(),
                        ),
                        manageKycTile(
                          title: 'Tier 3',
                          subtitle: "Click to upload required documents",
                          onpressed: () async {
                            if (_authController.profileSubscription.cacAccount!) {
                              if (_kycontroller.corporateKycModel.isEmpty) {
                                _openDialog();
                              } else {
                                final result = await _kycontroller.getDirectorAndShareholder();

                                if (result != null) {
                                  final res2 = await _kycontroller.getUploadedDirSha();

                                  Get.to(() => KycInfo2New(
                                        model2: res2,
                                        model: result,
                                        isVerified: bizlevel3Kyc(),
                                      ));
                                }
                              }
                            } else {
                              Get.to(KycInfo(
                                dailyCount: _kycontroller.userKycModel!.tier3[0].dailyTransactionLimitCount.toString(),
                                dailyLimit: _kycontroller.userKycModel!.tier3[0].dailyTransactionLimit.toString(),
                                singleLimit: _kycontroller.userKycModel!.tier3[0].singleTransactionLimit.toString(),
                                tier: '3',
                                name: "Driver's license/ NIN/ Voter's card/ International Passport",
                                isVerified: level3Kyc(),
                                onpressed: () {
                                  if (level2Kyc()) {
                                    Get.to(() => const Tier3Kyc());
                                  } else {
                                    // showSnackBar(
                                    //     content:
                                    //         'You need to complete Tier Level 2 first');
                                  }
                                },
                              ));
                            }
                          },
                          isVerified: isCac ? bizlevel3Kyc() : level3Kyc(),
                        ),
                        isCac
                            ? manageKycTile(
                                title: 'Tier 4',
                                subtitle: "Click there to upload required documents",
                                onpressed: () async {
                                  if (isCac) {
                                    final res2 = await _kycontroller.getUploadedDirSha();
                                    Get.to(() => CACtier4(
                                          model2: res2,
                                          isVerified: bizlevel4Kyc(),
                                        ));
                                    // if (bizlevel3Kyc()) {
                                    //   final res2 =
                                    //       await _kycontroller.getUploadedDirSha();
                                    //   Get.to(() => CACtier4(
                                    //         model2: res2,
                                    //         isVerified: bizlevel4Kyc(),
                                    //       ));
                                    // } else {
                                    //   showSnackBar(
                                    //       content:
                                    //           'You need to complete Tier Level 3 first');
                                    // }
                                  }
                                },
                                isVerified: isCac ? bizlevel4Kyc() : level4Kyc(),
                              )
                            : const SizedBox.shrink(),
                      ],
                    ),
                  ),
                  // const SupportWidget(),
                  const SizedBox(
                    height: 30,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool bizlevel1Kyc() {
    if (_kycontroller.emailVerificationStatus == 'APPROVED' && _kycontroller.phoneVerificationStatus == 'APPROVED') {
      return true;
    } else {
      return false;
    }
  }

  bool bizlevel2Kyc() {
    print("level 2 is ${_kycontroller.tier2?.status}");
    if (_kycontroller.tier2 == null || _kycontroller.tier2!.status != 'APPROVED') {
      return false;
    } else if (_kycontroller.tier2!.status == 'APPROVED') {
      return true;
    } else {
      return false;
    }
  }

  bool bizlevel3Kyc() {
    print("level 3 is ${_kycontroller.tier3?.status}");
    if (_kycontroller.tier3 == null || _kycontroller.tier3!.status != 'APPROVED') {
      return false;
    } else if (_kycontroller.tier3!.status == 'APPROVED') {
      return true;
    } else {
      return false;
    }
  }

  bool bizlevel4Kyc() {
    print("level 4 is ${_kycontroller.tier4?.status}");
    if (_kycontroller.tier4 == null || _kycontroller.tier4!.status != 'APPROVED') {
      return false;
    } else if (_kycontroller.tier4!.status == 'APPROVED') {
      return true;
    } else {
      return false;
    }
  }

  bool level1Kyc() {
    if (_kycontroller.userKycModel == null || _kycontroller.userKycModel?.tier1[0].status != 'APPROVED') {
      //shoube be false
      return true;
    } else if (_kycontroller.userKycModel?.tier1[0].status == 'APPROVED') {
      return true;
    } else {
      //shoube be false
      return true;
    }
  }

  bool level2Kyc() {
    if (_kycontroller.userKycModel == null || _kycontroller.userKycModel?.tier2[0].status != 'APPROVED') {
      return false;
    } else if (_kycontroller.userKycModel?.tier2[0].status == 'APPROVED') {
      return true;
    } else {
      return false;
    }
  }

  bool level3Kyc() {
    if (_kycontroller.userKycModel == null) {
      return false;
    } else {
      for (var element in _kycontroller.userKycModel!.tier3) {
        if (element.status != 'APPROVED') {
          return false;
        }
      }
      return true;
    }
  }

  bool level4Kyc() {
    if (_kycontroller.userKycModel == null) {
      return false;
    } else {
      for (var element in _kycontroller.userKycModel!.tier4) {
        if (element.status != 'APPROVED') {
          return false;
        }
      }
      return true;
    }
  }

  void launchUrl() async {
    urlq();
    // ignore: deprecated_member_use
    await launch(wayawebsite ?? 'https://wayabank.ng');
  }

  String? wayawebsite;

  void urlq() {
    String wayaUrl = url;
    if (wayaUrl.contains('staging')) {
      wayawebsite = "https://staging.wayabank.ng";
    } else {
      wayawebsite = "https://wayabank.ng";
    }
  }

  Widget manageKycTile(
      {required String title, required String subtitle, required bool isVerified, required Function onpressed}) {
    return GestureDetector(
      onTap: () {
        if (isCac) {
          onpressed();
        } else {
          if (_kycontroller.userKycModel != null) {
            onpressed();
          }
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5.0),
        child: Card(
          color: Colors.white,
          child: ListTile(
            title: Text(
              title,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ),
            trailing: isVerified
                ? const Icon(
                    Icons.check_circle_outline,
                    color: Colors.green,
                  )
                : const Icon(Icons.arrow_forward_ios),
          ),
        ),
      ),
    );
  }

  final labelStyle = const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black);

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

  void _openDialog() {
    showDialog(
      // barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(16.0),
              child: Form(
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
                          borderRadius: BorderRadius.circular(5),
                          borderSide: const BorderSide(
                            color: Color.fromRGBO(130, 130, 130, 1),
                            width: 0.5,
                          ),
                        ),
                        /*  enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Color.fromRGBO(130, 130, 130, 1),
                            width: 1,
                          ),
                        ), */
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
                        style: TextStyle(color: brandColorDark),
                      ),
                      /*  icon: const Icon(
                        Icons.arrow_drop_down,
                        color: Colors.black45,
                      ),
                      iconSize: 30,
                      style: TextStyle(color: brandColorDark),
                      buttonHeight: 50,
                      buttonPadding: const EdgeInsets.only(left: 0, right: 5),
                      dropdownDecoration: BoxDecoration(
                        color: Colors.white,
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
                      labelstyle: const TextStyle(
                          // fontSize: 14,
                          // fontWeight: FontWeight.w500,
                          color: Colors.black),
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
                    CustomTextField(
                      showTopLabel: true,
                      topLabelText: "Business Name",
                      textController: bBusinessNameController,
                      validator: (value) {
                        if (value != '') {
                          return null;
                        } else {
                          return "Business name cannot be empty";
                        }
                      },
                      counterText: '',
                      // keyboardType: TextInputType.number,
                      textCapitalization: TextCapitalization.words,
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
                    CustomTextField(
                      showTopLabel: true,
                      topLabelText: "Business Email Address",
                      textController: bBusinessEmailController,
                      validator: (val) {
                        return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                .hasMatch(val!)
                            ? null
                            : "Enter a valid email address";
                      },
                      keyboardType: TextInputType.emailAddress,
                    ),
                    CustomTextField(
                      showTopLabel: true,
                      topLabelText: "Business Phone Number",
                      textController: bBusinessPhoneNumberController,
                      maxLength: 11,
                      hintText: "081xxxxxxxx",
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
              ),
            ),
          ),
        );
      },
    );
  }

  onSuccess() {
    setState(() {});
    // Get.to(() => KycInfo2New(
    //       isVerified: bizlevel3Kyc(),
    //     ));
  }
}

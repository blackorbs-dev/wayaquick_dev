import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:linear_progress_bar/linear_progress_bar.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/kyc/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc/model/kyc_request_data.dart';
import 'package:wayaquick/features/kyc/views/upload_documents.dart';
import 'package:wayaquick/features/settings/controller/withdrawal_controller.dart';
import 'package:wayaquick/features/settings/model/bank_list_model.dart';
import 'package:wayaquick/features/settings/model/saved_banks_model.dart';

import '../../../constants/dark_mode_helper.dart';

class AccountInformation extends StatefulWidget {
  const AccountInformation({
    Key? key,
    this.model,
  }) : super(key: key);

  final SavedBanksModel? model;

  @override
  State<AccountInformation> createState() => _AccountInformationState();
}

class _AccountInformationState extends State<AccountInformation> {
//   final TextEditingController _accNameController = TextEditingController();
//   final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController ninController = TextEditingController();
  final TextEditingController bvnController = TextEditingController();

  final TextEditingController countryController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController lgaController = TextEditingController();

  final TextEditingController _dobController = TextEditingController();
  final _withdrawController = Get.put(WithdrawalController());

  final _kycController = Get.find<KycController>();

  final _authController = Get.find<WayaQuickAuthController>();

  GetBanksListModel? _selectedBank;
  bool saveAsDefault = false;

  String? accountProvider;

  final _formKey = GlobalKey<FormState>();

  // void getDetails() {
  //   accountProvider = _kycController.kyc.businessAccountProvider ;
  //   _accNumberController.text = _kycController.kyc.businessAccountNumber ?? '';
  // }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _kycController.getBusinessKYC(onsuccess: () {});
      _kycController.getDirectorDetails(onSuccess: assignDirectorDetails);
    });
    // SchedulerBinding.instance.addPostFrameCallback((_) {
    //   _withdrawController.getBanksList();
    //   getDetails();
    // });
    super.initState();
  }

  void assignDirectorDetails() {
    firstNameController.text = _kycController.directorData.value.firstName ?? '';
    lastNameController.text = _kycController.directorData.value.lastName ?? '';
    ninController.text = (_kycController.directorData.value.ninNumber ?? '').toString();
    bvnController.text = (_kycController.directorData.value.bvnNumber ?? '').toString();
  }

  @override
  void dispose() {
    super.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    bvnController.dispose();
    phoneNumberController.dispose();
    emailController.dispose();
    ninController.dispose();
    countryController.dispose();
    stateController.dispose();
    lgaController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _withdrawController.isLoading.value || _kycController.isLoading.value,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Upgrade KYC',
              style:
                  Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
            ),
            foregroundColor: getAppColor(Colors.white),
            backgroundColor: Theme.of(context).primaryColor,
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(5),
            child: Form(
              key: _formKey,
               child: AbsorbPointer(
    absorbing: _kycController.kyc.approvalStatus == 'PENDING' ||
               _kycController.kyc.approvalStatus == 'APPROVED',
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      child: Column(
                        children: [
                          Flexible(
                            child: ListView(
                              children: [
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '4 of 5 complete',
                                      style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      'Step 4/5',
                                      style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                LinearProgressBar(
                                  maxSteps: 5,

                                  progressColor: kPrimaryColor,
                                  backgroundColor: Colors.grey,
                                  currentStep: 4,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Director',
                                        style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      LabelTextFormField(
                                        controller: firstNameController,
                                        labelText: 'First Name',
                                        hintText: 'John',
                                        labelstyle:
                                            TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                        validator: (value) {
                                          if (value == '') {
                                            return null;
                                          } else if (value!.length < 3) {
                                            return 'length cannot be less than 3';
                                          } else {
                                            return null;
                                          }
                                        },
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      LabelTextFormField(
                                        controller: lastNameController,
                                        labelText: 'Last Name',
                                        hintText: 'Able',
                                        labelstyle:
                                            TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                        validator: (value) {
                                          if (value == '') {
                                            return null;
                                          } else if (value!.length < 3) {
                                            return 'length cannot be less than 3';
                                          } else {
                                            return null;
                                          }
                                        },
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      // LabelTextFormField(
                                      //   controller: TextEditingController(),
                                      //   labelText: 'Email',
                                      //   hintText: 'ayenibolaji07@gmail.com',
                                      //   labelstyle:
                                      //       TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                      //   validator: (value) {
                                      //     if (value == '') {
                                      //       return 'Email is required!';
                                      //     } else {
                                      //       return null;
                                      //     }
                                      //   },
                                      // ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      LabelTextFormField(
                                        controller: bvnController,
                                        labelText: 'BVN',
                                        hintText: '22452123442',
                                        keyboardType: TextInputType.number,
                                        maxLength: 11,
                                        labelstyle:
                                            TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                        validator: (value) {
                                          if (value == '') {
                                            return null;
                                          } else if (value!.length != 11) {
                                            return 'lenght must be 11';
                                          } else {
                                            return null;
                                          }
                                        },
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      LabelTextFormField(
                                        controller: ninController,
                                        labelText: 'NIN',
                                        maxLength: 11,
                                        keyboardType: TextInputType.number,
                                        hintText: '80231345839',
                                        labelstyle:
                                            TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                        validator: (value) {
                                          if (value == '') {
                                            return null;
                                          } else if (value!.length != 11) {
                                            return 'lenght must be 11';
                                          } else {
                                            return null;
                                          }
                                        },
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      // fieldLabel("DOB", true),
                                      // const SizedBox(
                                      //   height: 5,
                                      // ),
                                      // LabelTextFormField(
                                      //   hintText: 'Date of Birth',
                                      //   controller: _dobController,
                                      //   validator: (value) {
                                      //     if (value != '') {
                                      //       return null;
                                      //     } else {
                                      //       return "Field cannot be empty";
                                      //     }
                                      //   },
                                      //   onTap: () async {
                                      //     DateTime? pickedDate = await showDatePicker(
                                      //         builder: (context, child) {
                                      //           return Theme(
                                      //             data: Theme.of(context).copyWith(
                                      //               textTheme: const TextTheme(
                                      //                 bodyLarge: TextStyle(fontSize: 10.0),
                                      //                 //bodyText2: TextStyle(fontSize: 8.0),
                                      //               ),
                                      //               colorScheme: ColorScheme.light(
                                      //                 primary: primaryColor, // header background color
                                      //                 onPrimary: getAppColor(Colors.black), // header text color
                                      //                 onSurface: getAppColor(Colors.black), // body text color
                                      //               ),
                                      //               textButtonTheme: TextButtonThemeData(
                                      //                 style: TextButton.styleFrom(
                                      //                   foregroundColor: Colors.red, // button text color
                                      //                 ),
                                      //               ),
                                      //             ),
                                      //             child: child!,
                                      //           );
                                      //         },
                                      //         initialEntryMode: DatePickerEntryMode.calendarOnly,
                                      //         context: context,
                                      //         initialDate: DateTime.now(),
                                      //         firstDate: DateTime(
                                      //             2000), //DateTime.now() - not to allow to choose before today.
                                      //         lastDate: DateTime(2101));

                                      //     if (pickedDate != null) {
                                      //       print(pickedDate); //pickedDate output format => 2021-03-10 00:00:00.000
                                      //       String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
                                      //       print(formattedDate);

                                      //       setState(() {
                                      //         _dobController.text = formattedDate; //set output date to TextField value.
                                      //       });
                                      //     } else {
                                      //       print("Date is not selected");
                                      //     }
                                      //   },
                                      //   onChanged: (value) {},
                                      // ),
                                      LabelTextFormField(
                                        controller: countryController,
                                        labelText: 'Nationality',
                                        hintText: 'Nigeria',
                                        labelstyle:
                                            TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                        validator: (value) {
                                          if (value == '') {
                                            return null;
                                          } else if (value!.length < 3) {
                                            return 'length cannot be less than 3';
                                          } else {
                                            return null;
                                          }
                                        },
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      LabelTextFormField(
                                        controller: stateController,
                                        labelText: 'State',
                                        hintText: 'Lagos',
                                        labelstyle:
                                            TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                        validator: (value) {
                                          if (value == '') {
                                            return null;
                                          } else if (value!.length < 3) {
                                            return 'length cannot be less than 3';
                                          } else {
                                            return null;
                                          }
                                        },
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      LabelTextFormField(
                                        controller: lgaController,
                                        labelText: 'LGA',
                                        hintText: 'Ibeju',
                                        labelstyle:
                                            TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                        validator: (value) {
                                          if (value == '') {
                                            return null;
                                          } else if (value!.length < 3) {
                                            return 'length cannot be less than 3';
                                          } else {
                                            return null;
                                          }
                                        },
                                      ),
                                      // LabelTextFormField(
                                      //   isRequired: false,
                                      //   controller: TextEditingController(),
                                      //   labelText: 'Next of Kin Name',
                                      //   hintText: 'Biodun',
                                      //   labelstyle:
                                      //       TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                      // ),
                                      // LabelTextFormField(
                                      //   isRequired: false,
                                      //   controller: TextEditingController(),
                                      //   labelText: 'Next of Kin Email (Optional)',
                                      //   hintText: 'johndo@gmail.com',
                                      //   labelstyle:
                                      //       TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                      // ),
                                      // LabelTextFormField(
                                      //   isRequired: false,
                                      //   controller: TextEditingController(),
                                      //   labelText: 'Next of Kin Phone Number (Optional)',
                                      //   hintText: '000-00-0000',
                                      //   labelstyle:
                                      //       TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                      // ),
                                      // const Text(
                                      //   'We need a few more details about you and your \n business to give you the best service.',
                                      //   style: TextStyle(color: Colors.grey),
                                      // ),
                                      // const SizedBox(
                                      //   height: 20,
                                      // ),
                                      // fieldLabel('Account Provider', false),
                                      // const SizedBox(
                                      //   height: 4,
                                      // ),
                                      // DropdownButtonFormField2(
                                      //   decoration: InputDecoration(
                                      //     isDense: true,
                                      //     contentPadding: EdgeInsets.zero,
                                      //     border: OutlineInputBorder(
                                      //       borderRadius: BorderRadius.circular(5),
                                      //       borderSide: const BorderSide(
                                      //         color: Color.fromRGBO(130, 130, 130, 1),
                                      //         width: 0.5,
                                      //       ),
                                      //     ),
                                      //   ),
                                      //   isExpanded: true,
                                      //   hint: Text(
                                      //     'Select bank',
                                      //     style: TextStyle(color: brandColorDark),
                                      //   ),
                                      //   icon: Icon(
                                      //     Icons.arrow_drop_down,
                                      //     color: getAppColor(Colors.black45),
                                      //   ),
                                      //   iconSize: 30,
                                      //   style: TextStyle(color: brandColorDark),
                                      //   buttonHeight: 50,
                                      //   buttonPadding: const EdgeInsets.only(left: 0, right: 10),
                                      //   dropdownDecoration: BoxDecoration(
                                      //     borderRadius: BorderRadius.circular(15),
                                      //   ),
                                      //   // value: accountProvider,
                                      //   items: _withdrawController.listOfBanks
                                      //       .map((item) => DropdownMenuItem<dynamic>(
                                      //             value: item,
                                      //             child: Text(
                                      //               item.bankName!,
                                      //               style: const TextStyle(
                                      //                 fontSize: 14,
                                      //               ),
                                      //             ),
                                      //           ))
                                      //       .toList(),
                                      //   onChanged: (value) {
                                      //     _selectedBank = value;
                                      //     // _kycController.kyc.businessAccountProvider = value;
                                      //     if (_accNumberController.text.length == 10) {
                                      //       _withdrawController.verifyAccountNumber(
                                      //           _accNumberController.text, _selectedBank!.bankCode!, onSuccess);
                                      //     }
                                      //   },
                                      //   validator: (value) {
                                      //     if (value == null) {
                                      //       return 'Please select a bank!';
                                      //     }
                                      //     return null;
                                      //   },
                                      //   onSaved: (value) {
                                      //     accountProvider = value.toString();
                                      //   },
                                      // ),
                                      // if (widget.model != null)
                                      //   LabelTextFormField(
                                      //     readOnly: true,
                                      //     hintText: 'Bank Name',
                                      //     noBorder: true,
                                      //     controller: _bankNameController,
                                      //     validator: (value) {
                                      //       if (value != '') {
                                      //         return null;
                                      //       } else {
                                      //         return "Bank cannot be empty";
                                      //       }
                                      //     },
                                      //     onChanged: (value) {},
                                      //   ),
                                      // const SizedBox(
                                      //   height: 10,
                                      // ),
                                      // LabelTextFormField(
                                      //   hintText: 'Account Number',
                                      //   maxLength: 10,
                                      //   labelText: 'Account Number',
                                      //   controller: _accNumberController,
                                      //   keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                      //   inputFormatters: [
                                      //     FilteringTextInputFormatter.digitsOnly,
                                      //   ],
                                      //   validator: (value) {
                                      //     if (value != '') {
                                      //       return null;
                                      //     } else {
                                      //       return "Account Number cannot be empty";
                                      //     }
                                      //   },
                                      //   onChanged: (value) {
                                      //     if (_accNumberController.text.length == 10 && _selectedBank != null) {
                                      //       _withdrawController.verifyAccountNumber(
                                      //           _accNumberController.text, _selectedBank!.bankCode!, onSuccess);
                                      //     }
                                      //   },
                                      // ),
                                      // if (_withdrawController.nameOnBankAccount != null || widget.model != null)
                                      //   Padding(
                                      //     padding: const EdgeInsets.only(top: 3, bottom: 8),
                                      //     child: LabelTextFormField(
                                      //       readOnly: true,
                                      //       hintText: 'Account Name',
                                      //       labelText: 'Account Name',
                                      //       controller: _accNameController,
                                      //       keyboardType: TextInputType.name,
                                      //       inputFormatters: [
                                      //         FilteringTextInputFormatter.digitsOnly,
                                      //       ],
                                      //       validator: (value) {
                                      //         if (value != '') {
                                      //           return null;
                                      //         } else {
                                      //           return "Account Number not yet verified";
                                      //         }
                                      //       },
                                      //       onChanged: (value) {},
                                      //     ),
                                      //   ),
                                      const SizedBox(
                                        height: 40,
                                      ),
                                      //                                    _buzName.text = _kycController.kyc.businessName ?? '';
                                      // _buzDesc.text = _kycController.kyc.businessDescription ?? '';
                                      // industryName = _kycController.kyc.customBusinessName ?? '';
                                      // businessType = _kycController.kyc.businessType ?? '';
                                      // _cacNumberCont.text = _kycController.kyc.businessRegistrationNumber ?? '';
                                      // _emailAddress.text = _kycController.kyc.businessEmail ?? '';
                                      // _businessPhoneNumber.text = _kycController.kyc.businessPhoneNumber ?? '';
                                      // _country.text = _kycController.kyc.country ?? '';
                                      // _state.text = _kycController.kyc.state ?? '';
                                      // _localGovt.text = _kycController.kyc.lga ?? '';
                                      // _city.text = _kycController.kyc.city ?? '';
                                      // appController.text = _kycController.kyc.appLink ?? '';
                                      // _streetAddress.text = _kycController.kyc.streetAddress ?? '';
                                      // _facebookUrl.text = _kycController.kyc.facebookUrl ?? '';
                                      // _instagramUrl.text = _kycController.kyc.instagramUrl ?? '';
                                      // _twitterUrl.text = _kycController.kyc.twitterUrl ?? '';
                                      BtnElevated(
  child: const Text('Save & Continue'),
  onPressed: _kycController.kyc.approvalStatus == 'PENDING' ||
          _kycController.kyc.approvalStatus == 'APPROVED'
      ? () {
          showSnackBar(
              title: 'Info',
              content:
                  'Your KYC Status is ${_kycController.kyc.approvalStatus}');
        }
      : () {

         if (firstNameController.text.trim().isEmpty ||
              lastNameController.text.trim().isEmpty ||
              bvnController.text.trim().isEmpty ||
              ninController.text.trim().isEmpty ||
              countryController.text.trim().isEmpty ||
              stateController.text.trim().isEmpty ||
              lgaController.text.trim().isEmpty) {
            showSnackBar(
              title: 'Error',
              content: 'All fields are mandatory',
            );
            return;
          }
          if (!_formKey.currentState!.validate()) return;

          var merchantId = LocalStorage.getMerchantId();

          final kycModel = KycRequestDto(
            merchantId: merchantId,
            userBvnNumber: _kycController.kyc.bvnNumber,
            userNinNumber: _kycController.kyc.ninNumber,
            businessEmail: _kycController.kyc.businessEmail,
            websiteLink: _kycController.kyc.websiteLink,
            usePaymentLink: _kycController.kyc.usePaymentLink,
            businessPhoneNumber: _kycController.kyc.businessPhoneNumber,
            country: _kycController.kyc.country,
            state: _kycController.kyc.state,
            businessAccountName: _authController.merchantBankAccName,
            businessAccountNumber: _authController.merchantAccountNumber,
            businessAccountProvider: _authController.merchantBank,
            lga: _kycController.kyc.lga,
            city: _kycController.kyc.city,
            appLink: _kycController.kyc.appLink,
            streetAddress: _kycController.kyc.streetAddress,
            facebookUrl: _kycController.kyc.facebookUrl,
            instagramUrl: _kycController.kyc.instagramUrl,
            twitterUrl: _kycController.kyc.twitterUrl,
            businessRegistrationNumber: _kycController.kyc.businessRegistrationNumber,
            businessName: _kycController.kyc.businessName,
            businessDescription: _kycController.kyc.businessDescription,
            directorFirstName: firstNameController.text.trim(),
            directorLastName: lastNameController.text.trim(),
            directorBvnNumber: int.tryParse(bvnController.text),
            directorNinNumber: int.tryParse(ninController.text),
            businessIndustry: _kycController.kyc.businessIndustry,
            draft: true,
            businessType: "REGISTERED_BUSINESS",
            businessRegistrationType: "INCORPORATED_TRUSTEES",
            identificationType: "NATIONAL_ID",
            businessAddressProveType: "UTILITY_BILL",
          );

          // ✅ Update KYC object locally before sending
          _kycController.kyc.directorFirstName = firstNameController.text.trim();
_kycController.kyc.directorLastName = lastNameController.text.trim();
_kycController.kyc.directorBvnNumber = int.tryParse(bvnController.text);
_kycController.kyc.directorNinNumber = int.tryParse(ninController.text);
_kycController.kyc.businessAccountName = _authController.merchantBankAccName;
_kycController.kyc.businessAccountNumber = _authController.merchantAccountNumber;
_kycController.kyc.businessAccountProvider = _authController.merchantBank;

          _kycController.createBusinesskycVm(
            data: kycModel,
            onSuccess: () {
              // Navigate only after KYC is updated
              Get.to(() => const UploadDocuments());
            },
          );
        },
),

                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      )
    );
  }

  _navigate() {
    Get.to(() => const UploadDocuments());
  }

  void onSuccess() {}
}

// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/custom_dropdown.dart';
import 'package:wayaquick/core/widgets/image_formfield.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/kyc2/model/director_kyc.dart';
import 'package:wayaquick/features/kyc2/model/director_shareholder.dart';

import '../../auth/controller/auth_controller.dart';
import '../controller/kyc_controller.dart';
import '../model/all_cac_document.dart' as alldoc;

class ShareHolderDetails extends StatefulWidget {
  const ShareHolderDetails({
    Key? key,
    required this.couunt,
    required this.model2,
    this.model,
  }) : super(key: key);
  final String couunt;
  final List<alldoc.AllCaCdocuments> model2;
  final Director? model;

  @override
  State<ShareHolderDetails> createState() => _ShareHolderDetailsState();
}

class _ShareHolderDetailsState extends State<ShareHolderDetails> {
  alldoc.AllCaCdocuments? utilityHouse;
  alldoc.AllCaCdocuments? utilityOffice;
  alldoc.AllCaCdocuments? identityCard;

  alldoc.AllCaCdocuments? photo;
  String? selectedNationality;
  String? selectedState;

  String? selectedId;

  @override
  void initState() {
    final model = widget.model;
    if (model != null) {
      percentOwnership.text = model.ownershipCut!.toInt().toString();
      firstNameController.text = model.firstName!;
      lastNameController.text = model.lastName!;
      otherNameController.text = model.otherName!;
      emailController.text = model.email!;
      directorPhoneNumberController.text = model.phone!;
      bvnNumberController.text = model.bvn!;
      _dobController.text = DateFormat('yyyy-MM-dd').format(model.dob!);
      // selectedIdController.text = model.
      lgaController.text = model.lga!;
      fullHouseController.text = model.address!;
      nextofKinEmailController.text = model.email!;
      nextofKinPhoneNumberController.text = model.phone!;
      nextofKinfirstNameController.text = model.nextOfKinFirstName!;
      nextofKinlastNameController.text = model.nextOfKinLastName!;
      nextofKinHouseController.text = model.nextOfKinAddress!;

      selectedState = model.state;
      selectedNationality = model.nationality;
      selectedState = model.state;
      stateController.text = model.state ?? '';

      nationalityController.text = model.nationality ?? '';
      utilityHouse = widget.model2.where((element) => element.docType == 'UTILITY-HOUSE').first;
      utilityOffice = widget.model2.where((element) => element.docType == 'UTILITY-OFFICE').first;
      photo = widget.model2.where((element) => element.docType == 'PHOTO').first;
      identityCard = widget.model2.firstWhereOrNull((element) {
        return element.docType!.toLowerCase().contains('international') ||
            element.docType!.toLowerCase().contains('voter') ||
            element.docType!.toLowerCase().contains('nin') ||
            element.docType!.toLowerCase().contains('driver');
      });
      selectedId = doclist.firstWhereOrNull((element) => element == identityCard?.docType);
      selectedIdController.text = selectedId ?? '';

      if (utilityHouse != null) {
        utilityHouseController.text = utilityHouse!.docUrl!;
        print(utilityCompanyController.text);
      }
      if (utilityOffice != null) {
        utilityCompanyController.text = utilityOffice!.docUrl!;
      }
      if (photo != null) {
        passportController.text = photo!.docUrl!;
      }
      if (identityCard != null) {
        idUrlController.text = photo!.docUrl!;
      }
    }
    super.initState();
  }

  final kycController = Get.find<KYCController>();
  final firstNameController = TextEditingController();
  final percentOwnership = TextEditingController();
  final lastNameController = TextEditingController();
  final otherNameController = TextEditingController();
  final directorPhoneNumberController = TextEditingController();

  final nextofKinfirstNameController = TextEditingController();
  final nextofKinlastNameController = TextEditingController();
  final nextofKinPhoneNumberController = TextEditingController();
  final nextofKinEmailController = TextEditingController();
  final nextofKinHouseController = TextEditingController();
  bool isIdApproved = false;

  final emailController = TextEditingController();
  final bvnNumberController = TextEditingController();
  final idNumberController = TextEditingController();
  final nationalityController = TextEditingController();
  final stateController = TextEditingController();
  final lgaController = TextEditingController();
  final fullHouseController = TextEditingController();
  final utilityHouseController = TextEditingController();
  final utilityCompanyController = TextEditingController();

  final idUrlController = TextEditingController();
  final passportController = TextEditingController();
  final selectedIdController = TextEditingController();
  final _dobController = TextEditingController();

  final bPersonalEmailController = TextEditingController();

  final bcityController = TextEditingController();
  final authController = Get.find<WayaQuickAuthController>();

  final labelStyle = const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black);
  final _formKey = GlobalKey<FormState>();

  List doclist = ['NIN', 'INTERNATIONAL_PASSPORT', "VOTERS_CARD", "DRIVER_LICENCE"];
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: kycController.isLoading.value || authController.isLoading.value,
        child: WillPopScope(
          onWillPop: () async {
            Get.back();
            if (isSucess) {
              Get.back();
            }

            return true;
          },
          child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: const Text('Tier 3'),
              foregroundColor: Colors.white,
              elevation: 1,
              backgroundColor: primaryColor,
            ),
            body: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 25.0),
                    child: Column(
                      children: [
                        Text(
                          "Shareholder’s Details (Holding 5% and above of the company",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: primaryColor),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "Shareholder ${widget.couunt}",
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                            ),
                            // Row(
                            //   children: [
                            //     const Text('Status:'),
                            //     const SizedBox(
                            //       width: 5,
                            //     ),
                            //     Container(
                            //       padding: const EdgeInsets.symmetric(
                            //           horizontal: 10),
                            //       alignment: Alignment.center,
                            //       decoration:
                            //           const BoxDecoration(color: Colors.green),
                            //       height: 30.h,
                            //       child: Text(
                            //         widget.model != null? widget.model.status!: 'Not Co'
                            //         style: TextStyle(color: Colors.white),
                            //       ),
                            //     ),
                            //   ],
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Form(
                    key: _formKey,
                    child: Flexible(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            LabelTextFormField(
                              labelText: "% Ownership",
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              hintText: '',
                              counterText: '',
                              maxLength: 3,
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: percentOwnership,
                              validator: (value) {
                                if (value == '') {
                                  return "Field cannot be empty";
                                } else if (int.parse(value!) > 100) {
                                  return 'Value must be between 0 - 100%';
                                } else {
                                  return null;
                                }
                              },
                              onChanged: (value) async {},
                            ),
                            LabelTextFormField(
                              labelText: "First name",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: firstNameController,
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
                              labelText: "Other name",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: otherNameController,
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
                              labelText: "Last name",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: lastNameController,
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
                              labelText: "Email address",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: emailController,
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
                              maxLength: 11,
                              counterText: '',
                              labelText: "Phone number",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: directorPhoneNumberController,
                              validator: (value) => value!.length == 11 ? null : "Phone number must be 11 digits",
                              keyboardType: TextInputType.phone,
                              onChanged: (value) async {},
                            ),
                            LabelTextFormField(
                              maxLength: 11,
                              counterText: '',
                              labelText: "BVN number",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: bvnNumberController,
                              validator: (value) {
                                if (value == '') {
                                  return "Field cannot be empty";
                                } else {
                                  return null;
                                }
                              },
                              onChanged: (value) async {},
                              suffix: null,
                            ),
                            LabelTextFormField(
                              suffixIcon: const Icon(Icons.calendar_month),
                              readOnly: true,
                              hintText: '',
                              labelText: 'Date of Birth',
                              labelstyle: const TextStyle(color: Colors.black),
                              // noBorder: true,
                              controller: _dobController,
                              validator: (value) {
                                if (value != '') {
                                  return null;
                                } else {
                                  return "Field cannot be empty";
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
                                  firstDate: DateTime(1900), //DateTime.now() - not to allow to choose before today.
                                  lastDate: DateTime.now(),
                                );

                                if (pickedDate != null) {
                                  String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);

                                  setState(() {
                                    _dobController.text = formattedDate; //set output date to TextField value.
                                  });
                                } else {}
                              },
                              onChanged: (value) {},
                            ),
                            CustomDropDownWidget(
                              value: selectedNationality,
                              lableStyle: labelStyle,
                              withBorder: true,
                              labelText: 'Nationality',
                              hintText: '',
                              items: ['Nigeria']
                                  .map((item) => DropdownMenuItem<String>(
                                        value: item,
                                        child: Text(item, style: labelStyle),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                nationalityController.text = value;
                              },
                              onSaved: (value) {},
                              validator: (value) {
                                if (value == null) {
                                  return 'Please select a value';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            CustomDropDownWidget(
                              value: selectedState,
                              lableStyle: labelStyle,
                              withBorder: true,
                              labelText: 'State',
                              hintText: '',
                              items: nigeriaStates
                                  .map((item) => DropdownMenuItem<String>(
                                        value: item,
                                        child: Text(item, style: labelStyle),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                stateController.text = value;
                              },
                              onSaved: (value) {},
                              validator: (value) {
                                if (value == null) {
                                  return 'Please select state.';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            LabelTextFormField(
                              labelText: "Local Government",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: lgaController,
                              validator: (value) {
                                if (value == '') {
                                  return "Field cannot be empty";
                                } else {
                                  return null;
                                }
                              },
                              onChanged: (value) async {},
                            ),
                            CustomDropDownWidget(
                              value: selectedId,
                              lableStyle: labelStyle,
                              withBorder: true,
                              labelText: 'Select ID Type',
                              hintText: '',
                              items: ['NIN', 'INTERNATIONAL_PASSPORT', "VOTERS_CARD", "DRIVER_LICENCE"]
                                  .map((item) => DropdownMenuItem<String>(
                                        value: item,
                                        child: Text(item, style: labelStyle),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                selectedId = value;
                                selectedIdController.text = value;
                                setState(() {});
                              },
                              onSaved: (value) {},
                              validator: (value) {
                                if (value == null) {
                                  return 'Please select an item';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            selectedId == null
                                ? const SizedBox.shrink()
                                : LabelTextFormField(
                                    labelText: "ID Number",
                                    hintText: '',
                                    labelstyle: labelStyle,
                                    noBorder: false,
                                    controller: idNumberController,
                                    suffix: GestureDetector(
                                      onTap: () async {
                                        Map<String, dynamic> data = {};
                                        String url = '';
                                        if (selectedId != null) {
                                          // fyCacRegNo2/NIN?firstName=ayo&lastName=deji&lga=iwolga&regNo=133131313122
                                          if (selectedId == 'VOTERS_CARD') {
                                            // data = {
                                            //   "regNo": idNumberController.text,
                                            //   "lga": lgaController.text,
                                            //   "state": stateController.text,
                                            //   "firstName":
                                            //       firstNameController.text,
                                            //   "lastName":
                                            //       lastNameController.text,
                                            //   "dob": _dobController.text,
                                            // };
                                            url =
                                                '$selectedId?dob=${_dobController.text}&firstName=${firstNameController.text}&lastName=${lastNameController.text}&lga=${lgaController.text}&state=${stateController.text}&regNo=${idNumberController.text}';
                                          }
                                          if (selectedId == 'INTERNATIONAL_PASSPORT') {
                                            // data = {
                                            //   "regNo": idNumberController.text,

                                            //   "lastName":
                                            //       lastNameController.text,

                                            // };
                                            url =
                                                '$selectedId?lastName=${lastNameController.text}&regNo=${idNumberController.text}';
                                          }
                                          if (selectedId == 'DRIVER_LICENCE') {
                                            // data = {
                                            //   "regNo": idNumberController.text,
                                            //   "lga": lgaController.text,

                                            //   "firstName":
                                            //       firstNameController.text,
                                            //   "lastName":
                                            //       lastNameController.text,
                                            //   "dob": _dobController.text,
                                            // };
                                            url =
                                                '$selectedId?dob=${_dobController.text}&firstName=${firstNameController.text}&lastName=${lastNameController.text}&lga=${lgaController.text}&regNo=${idNumberController.text}';
                                          }
                                          if (selectedId == 'NIN') {
                                            // data = {
                                            //   "regNo": idNumberController.text,
                                            // };
                                            url = '$selectedId?regNo=${idNumberController.text}';
                                          }
                                        }

                                        final result = await authController.verfiyDocument2(query: url);
                                        if (result != null) {
                                          isIdApproved = true;
                                          setState(() {});
                                        }
                                      },
                                      child: Text(
                                        'Click to verify',
                                        style: TextStyle(color: primaryColor),
                                      ),
                                    ),
                                    // keyboardType:
                                    //     const TextInputType.numberWithOptions(
                                    //         decimal: true),
                                    validator: (value) {
                                      if (value == '') {
                                        return "Field cannot be empty";
                                      } else {
                                        return null;
                                      }
                                    },
                                    onChanged: (value) async {},
                                  ),
                            ImagePickerFormField(
                              onChanged: (value) async {
                                if (value != null) {
                                  final imageUrl = await kycController.uploadImage(value, fileName: 'utilityCompany');
                                  if (imageUrl != null) {
                                    idUrlController.text = imageUrl;
                                  }
                                }
                              },
                              validator: (imageFile) {
                                if (idUrlController.text.isNotEmpty) {
                                  return null;
                                }

                                if (idUrlController.text.isEmpty) {
                                  return 'Unable to upload,select image and try again';
                                }
                                if (imageFile == null) {
                                  return 'Please select an image';
                                }
                                if (idUrlController.text.isEmpty) {
                                  return 'Unable to upload, try again';
                                }

                                return null;
                              },
                              labelText: 'Upload ID ${getStatus(identityCard)}',
                            ),
                            ImagePickerFormField(
                              onChanged: (value) async {
                                if (value != null) {
                                  final imageUrl = await kycController.uploadImage(value, fileName: 'utilityCompany');
                                  if (imageUrl != null) {
                                    passportController.text = imageUrl;
                                  }
                                }
                              },
                              validator: (imageFile) {
                                if (passportController.text.isNotEmpty) {
                                  return null;
                                }
                                if (passportController.text.isEmpty) {
                                  return 'Unable to upload, try again';
                                }
                                if (imageFile == null) {
                                  return 'Please select an image';
                                }
                                if (passportController.text.isEmpty) {
                                  return 'Unable to upload, try again';
                                }

                                return null;
                              },
                              labelText: 'Passport Photograph ${getStatus(photo)}',
                              // status: photo?.status == 'APPROVED'? photo?.status: photo?.status == 'REJECTED'? '${photo?.status} - ${photo?.reason}':photo?.status ,
                            ),
                            LabelTextFormField(
                              labelText: "Full House Address",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: fullHouseController,
                              validator: (value) {
                                if (value == '') {
                                  return "Field cannot be empty";
                                } else {
                                  return null;
                                }
                              },
                              onChanged: (value) async {},
                            ),
                            ImagePickerFormField(
                              onChanged: (value) async {
                                if (value != null) {
                                  final imageUrl = await kycController.uploadImage(value, fileName: 'utilityCompany');
                                  if (imageUrl != null) {
                                    utilityHouseController.text = imageUrl;
                                  }
                                }
                              },
                              labelText:
                                  'Utility bill / proof of address of the shareholder not older than 3 month. Should tie to the house address ${getStatus(utilityHouse)}',
                              validator: (imageFile) {
                                if (utilityHouseController.text.isNotEmpty) {
                                  return null;
                                }
                                if (utilityHouseController.text.isEmpty) {
                                  return 'Unable to upload image, select and try again';
                                }
                                if (imageFile == null) {
                                  return 'Please select an image';
                                }
                                if (utilityHouseController.text.isEmpty) {
                                  return 'Unable to upload, select and try again';
                                }

                                return null;
                              },
                            ),
                            ImagePickerFormField(
                              // autovalidateMode: AutovalidateMode.always,
                              onChanged: (value) async {
                                if (value != null) {
                                  final imageUrl = await kycController.uploadImage(value, fileName: 'utilityCompany');
                                  if (imageUrl != null) {
                                    utilityCompanyController.text = imageUrl;
                                  }
                                }
                              },
                              validator: (imageFile) {
                                if (utilityCompanyController.text.isNotEmpty) {
                                  return null;
                                }
                                if (utilityCompanyController.text.isEmpty) {
                                  return 'Unable to upload, select and try again';
                                }
                                if (imageFile == null) {
                                  return 'Please select an image';
                                }
                                if (utilityCompanyController.text.isEmpty) {
                                  return 'Unable to upload, try again';
                                }

                                return null;
                              },
                              labelText:
                                  'Utility bill / proof of address of the shareholder not older than 3 month. Should tie to the company addresses ${getStatus(utilityOffice)}',
                            ),
                            LabelTextFormField(
                              labelText: "Next of Kin First name",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: nextofKinfirstNameController,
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
                              labelText: "Next of Kin Last name",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: nextofKinlastNameController,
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
                              labelText: "Next of Kin Email address",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: nextofKinEmailController,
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
                              counterText: '',
                              maxLength: 11,
                              labelText: "Next of Kin Phone number",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: nextofKinPhoneNumberController,
                              validator: (value) => value!.length == 11 ? null : "Phone number must be 11 digits",
                              keyboardType: TextInputType.phone,
                              onChanged: (value) async {},
                            ),
                            LabelTextFormField(
                              labelText: "Next of Kin Full House Address",
                              hintText: '',
                              labelstyle: labelStyle,
                              noBorder: false,
                              controller: nextofKinHouseController,
                              validator: (value) {
                                if (value == '') {
                                  return "Field cannot be empty";
                                } else {
                                  return null;
                                }
                              },
                              onChanged: (value) async {},
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 30),
                              child: GestureDetector(
                                onTap: () {
                                  if (_formKey.currentState!.validate()) {
                                    final model = DirectorKyc(
                                        idNumber: idNumberController.text,
                                        isIdApproved: isIdApproved,
                                        address: fullHouseController.text,
                                        bvn: bvnNumberController.text,
                                        dob: _dobController.text,
                                        email: emailController.text,
                                        firstName: firstNameController.text,
                                        idCard: isIdApproved, //shoulbe be true
                                        idCardType: selectedIdController.text,
                                        idCardUrl: idUrlController.text,
                                        lastName: lastNameController.text,
                                        lga: lgaController.text,
                                        nationality: nationalityController.text,
                                        nextOfKinAddress: nextofKinHouseController.text,
                                        nextOfKinEmail: nextofKinEmailController.text,
                                        nextOfKinFirstName: nextofKinfirstNameController.text,
                                        nextOfKinLastName: nextofKinlastNameController.text,
                                        nextOfKinPhone: nextofKinPhoneNumberController.text,
                                        otherName: otherNameController.text,
                                        ownershipCut: int.parse(percentOwnership.text),
                                        passport: getStatus(photo).contains('APPROVED') ? false : true,
                                        passportUrl: passportController.text,
                                        phone: directorPhoneNumberController.text,
                                        state: stateController.text,
                                        utilityHouse: getStatus(utilityHouse).contains('APPROVED') ? false : true,
                                        utilityHouseUrl: utilityHouseController.text,
                                        utilityOffice: getStatus(utilityOffice).contains('APPROVED') ? false : true,
                                        utilityOfficeUrl: utilityCompanyController.text);
                                    print(model);
//09135809966
                                    kycController.shareHolderCACUpload(
                                        isUpdate: widget.model != null ? true : false,
                                        model: model,
                                        onDone: updateSuccesful,
                                        shareholderId:
                                            widget.model == null ? null : int.parse(widget.model!.id.toString()));
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(color: primaryColor),
                                  height: 40.h,
                                  child: const Text(
                                    'Save and Continue',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String getStatus(alldoc.AllCaCdocuments? model) {
    if (model != null && model.status != null) {
      if (model.status == 'APPROVED') {
        '\nStatus - ${model.status!}';
      }
      if (model.status == 'REJECTED') {
        return '\nStatus - ${model.status} - ${model.reason}';
      }
      return '\nStatus - ${model.status!}';
    } else {
      return '';
    }
  }

  bool isSucess = false;

  void updateSuccesful() {
    isSucess = true;
    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              backgroundColor: Colors.white,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
              content: Builder(
                builder: (context) {
                  // Get available height and width of the build area of this widget. Make a choice depending on the size.
                  var height = MediaQuery.of(context).size.height;
                  var width = MediaQuery.of(context).size.width;

                  return Container(
                      color: Colors.white,
                      height: height * 0.15,
                      width: width * 0.5,
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomSvg(
                            assetName: success2,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Document Updated Successfully',
                            style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
                          )
                        ],
                      ));
                },
              ),
            ));
  }
}

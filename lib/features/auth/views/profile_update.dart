// ignore_for_file: avoid_print
import 'dart:io';

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/model/getProfileModel.dart';

import '../../../constants/dark_mode_helper.dart';

class ProfileUpdate extends StatefulWidget {
  const ProfileUpdate({Key? key}) : super(key: key);

  @override
  State<ProfileUpdate> createState() => _ProfileUpdateState();
}

class _ProfileUpdateState extends State<ProfileUpdate> {
  File? image;
  String? gender;

  GetProfileModel? updateProfileRequestData;

  final _authController = Get.find<WayaQuickAuthController>();
  final introdata = GetStorage();

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _middleNameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController dateinput = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _addressNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  void getDetails() {
    _firstNameController.text = _authController.profileModel.firstName ?? '';
    // gender = _authController.profileModel.gender!.toUpperCase() ?? '';
    _lastNameController.text = _authController.profileModel.surname ?? '';
    _middleNameController.text = _authController.profileModel.middleName ?? '';
    _phoneNumberController.text = _authController.profileModel.phoneNumber ?? '';
    _emailController.text = _authController.profileModel.email ?? '';
    _cityController.text = _authController.profileModel.city ?? '';
    _addressNameController.text = _authController.profileModel.address ?? '';
    _dobController.text = _authController.profileModel.dateOfBirth ?? '';
  }

  @override
  void initState() {
    if (_authController.profileModel.email != null) {
      getDetails();
    }
    _authController.getProfileDetails(onsucess: onsuccess);
    getDetails();
    print('what is here');
    super.initState();
  }

 void prepareRequestData() {
  final profile = _authController.profileModel;

  updateProfileRequestData = GetProfileModel(
    profileId: profile.profileId,
    firstName: profile.firstName, // ✅ REQUIRED
    surname: profile.surname,     // ✅ REQUIRED
    middleName: _middleNameController.text,
    dateOfBirth: _dobController.text,
    address: _addressNameController.text,
    city: _cityController.text,
    gender: profile.gender,
    district: profile.district,
    state: profile.state,
  );
}


  @override
  void dispose() {
    super.dispose();
    _lastNameController.dispose();
    _middleNameController.dispose();
    _phoneNumberController.dispose();
    _emailController.dispose();
    _cityController.dispose();
    _addressNameController.dispose();
    _dobController.dispose();
  }

  void onsuccess() async {
    getDetails();
    Future.delayed(const Duration(seconds: 2), () {
      prepareRequestData();
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    String? accNumber = introdata.read('account number');
    String? merchantId = introdata.read('merchantId');
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _authController.isLoading.value,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: primaryColor,
            automaticallyImplyLeading: true,
            foregroundColor: getAppColor(Colors.white),
            centerTitle: true,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox.shrink(),
                const Text(
                  'Update Profile',
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    prepareRequestData();
                    if (updateProfileRequestData != null) {
                     // _authController.updateProfile(updateProfileRequestData!);
                     _authController.updatePersonalProfile(
                      requestData: updateProfileRequestData!,
                      onSuccess: updateSuccessful,
                    );

                    }
                  },
                  child: const Text(
                    'Save',
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  image == null
                      ? CachedNetworkImage(
                          imageUrl: _authController.profileModel.profileImage == null ||
                                  _authController.profileModel.profileImage == ''
                              ? "https://pixabay.com/vectors/blank-profile-picture-mystery-man-973460/"
                              : _authController.profileModel.profileImage!,
                          placeholder: (context, url) => const CircularProgressIndicator(),
                          errorWidget: (context, url, error) => const Icon(
                            Icons.person,
                            size: 100,
                          ),
                          imageBuilder: (context, imageProvider) => Container(
                            width: 100.0,
                            height: 100.0,
                            decoration: BoxDecoration(
                              border: Border.all(width: 2, color: primaryColor),
                              shape: BoxShape.circle,
                              image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
                            ),
                          ),
                        )
                      : CircleAvatar(
                          backgroundImage: FileImage(
                            image!,
                          ),
                          radius: 64,
                        ),
                  const SizedBox(
                    height: 10,
                  ),
                  GestureDetector(
                    onTap: selectImage,
                    child: const Text(
                      'Change Profile Image',
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const SizedBox(
                    height: 5,
                  ),

                  fieldLabel("First Name ", false),
                  SizedBox(
                    height: size4.h,
                  ),
                  LabelTextFormField(
                    fillColor: Colors.grey.withOpacity(0.3),
                    readOnly: true,
                    hintText: 'First name',
                    // noBorder: true,
                    controller: _firstNameController,
                    validator: (value) {
                      if (value != '') {
                        return null;
                      } else {
                        return "Field cannot be empty";
                      }
                    },
                  ),
                  fieldLabel("Middle Name ", false),
                  SizedBox(
                    height: size4.h,
                  ),
                  LabelTextFormField(
                    hintText: 'Middle name',
                    // noBorder: true,
                    controller: _middleNameController,
                    validator: (value) {
                      if (value != '') {
                        return null;
                      } else {
                        return "Field cannot be empty";
                      }
                    },
                    onChanged: (value) {
                      _authController.profileModel.middleName = value;
                    },
                  ),
                  fieldLabel("Last Name ", false),
                  SizedBox(
                    height: size4.h,
                  ),
                  LabelTextFormField(
                    fillColor: Colors.grey.withOpacity(0.3),
                    readOnly: true,
                    hintText: 'Last Name',
                    // noBorder: true,
                    controller: _lastNameController,
                    validator: (value) {
                      if (value != '') {
                        return null;
                      } else {
                        return "Field cannot be empty";
                      }
                    },
                  ),
                  fieldLabel("Date of Birth ", false),
                  SizedBox(
                    height: size4.h,
                  ),
                  LabelTextFormField(
                    hintText: 'Date of Birth',
                    controller: _dobController,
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
                          initialEntryMode: DatePickerEntryMode.calendarOnly,
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000), //DateTime.now() - not to allow to choose before today.
                          lastDate: DateTime(2101));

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
                    onChanged: (value) {
                      _authController.profileModel.dateOfBirth = value;
                    },
                  ),
                  //fieldLabel("Gender", false),
                  SizedBox(
                    height: size4.h,
                  ),

                  Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: Text(
                          'Contact Details',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: getAppColor(Colors.black), fontSize: 20, fontWeight: FontWeight.w400),
                        ),
                      )),
                  fieldLabel("Email ", false),
                  SizedBox(
                    height: size4.h,
                  ),
                  LabelTextFormField(
                    fillColor: Colors.grey.withOpacity(0.3),
                    readOnly: true,
                    hintText: 'Email',
                    // noBorder: true,
                    controller: _emailController,
                    validator: (value) {
                      if (value != '') {
                        return null;
                      } else {
                        return "Field cannot be empty";
                      }
                    },
                  ),
                  fieldLabel("Phone Number", false),
                  SizedBox(
                    height: size4.h,
                  ),
                  LabelTextFormField(
                    fillColor: Colors.grey.withOpacity(0.3),
                    readOnly: true,
                    hintText: 'PhoneNumber',
                    controller: _phoneNumberController,
                    validator: (value) {
                      if (value != '') {
                        return null;
                      } else {
                        return "Field cannot be empty";
                      }
                    },
                  ),
                  fieldLabel("City", false),
                  SizedBox(
                    height: size4.h,
                  ),
                  LabelTextFormField(
                    hintText: 'City',
                    controller: _cityController,
                    validator: (value) {
                      if (value != '') {
                        return null;
                      } else {
                        return "Field cannot be empty";
                      }
                    },
                    onChanged: (value) {
                      if (value != '') {
                        _authController.profileModel.city = value;
                      }
                    },
                  ),
                  fieldLabel("Address", false),
                  SizedBox(
                    height: size4.h,
                  ),
                  LabelTextFormField(
                    hintText: 'Address',
                    controller: _addressNameController,
                    validator: (value) {
                      if (value != '') {
                        return null;
                      } else {
                        return "field cannot be empty";
                      }
                    },
                    onChanged: (value) {
                      if (value != '') {
                        _authController.profileModel.address = value;
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  updateSuccessful() {
    _authController.image = image;
    DefaultCacheManager manager = DefaultCacheManager();
    manager.emptyCache();

    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              backgroundColor: getAppColor(Colors.white),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
              content: Builder(
                builder: (context) {
                  // Get available height and width of the build area of this widget. Make a choice depending on the size.
                  var height = MediaQuery.of(context).size.height;
                  var width = MediaQuery.of(context).size.width;

                  return Container(
                      color: getAppColor(Colors.white),
                      height: height * 0.15,
                      width: width * 0.5,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CustomSvg(
                            assetName: success,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Profile Updated Successfully',
                            style:
                                TextStyle(color: getAppColor(Colors.black), fontSize: 14, fontWeight: FontWeight.w500),
                          )
                        ],
                      ));
                },
              ),
            ));
    Navigator.pop(context);
  }

  void selectImage() async {
    image = await pickImageFromGallery();
    setState(() {});

    print(image);
    print(image!.path);
   // _authController.uploadImage(image!, onsuccess: updateSuccessful);
   _authController.uploadImage(
   image!,
  onSuccess: updateSuccessful,
);

  }
}

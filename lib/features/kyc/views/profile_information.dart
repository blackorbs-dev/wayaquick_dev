import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:linear_progress_bar/linear_progress_bar.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/model/getProfileModel.dart';
import 'package:wayaquick/features/kyc/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc/views/contact_verification_screen.dart';

import '../../../constants/dark_mode_helper.dart';

class ProfileInformation extends StatefulWidget {
  const ProfileInformation({Key? key}) : super(key: key);
  // final KycModel model;

  @override
  State<ProfileInformation> createState() => _ProfileInformationState();
}

class _ProfileInformationState extends State<ProfileInformation> {
  GetProfileModel? updateProfileRequestData;
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();

  final phoneNumberController = TextEditingController();
  final cityController = TextEditingController();
  final lgaController = TextEditingController();
  final streetAddressController = TextEditingController();
  String? selectedState;
  bool _kycLoaded = false;


    bool get isLocked {
  final status = _kycController.kyc.approvalStatus;
  return status == 'PENDING' || status == 'APPROVED';
}


  final _kycController = Get.find<KycController>();

  final _authController = Get.find<WayaQuickAuthController>();

  final _formKey = GlobalKey<FormState>();

  bool _isLocked = false;


String sanitizeValue(String? value) {
  if (value == null) return '';

  final v = value.trim().toLowerCase();

  if (v.isEmpty) return '';
  if (v == 'unknown') return '';
  if (v == 'business address') return '';

  return value;
}



//  void getDetails() {
//   final profile = _authController.profileModel;

//   if (profile.profileId == null) return;

//   firstNameController.text = profile.firstName ?? '';
//   lastNameController.text = profile.surname ?? '';
//   emailController.text = profile.email ?? '';
//   phoneNumberController.text = profile.phoneNumber ?? '';

//   if (profile.city != null && profile.city!.isNotEmpty) {
//     cityController.text = profile.city!;
//   }

//   if (profile.district != null && profile.district!.isNotEmpty) {
//     lgaController.text = profile.district!;
//   }

//   if (profile.address != null && profile.address!.isNotEmpty) {
//     streetAddressController.text = profile.address!;
//   }

//   selectedState = profile.state;
// }


void assignDetails() {
  final profile = _authController.profileModel;

  if (profile.profileId == null) return;

  firstNameController.text = sanitizeValue(profile.firstName);
  lastNameController.text = sanitizeValue(profile.surname);
  emailController.text = sanitizeValue(profile.email);
  phoneNumberController.text = sanitizeValue(profile.phoneNumber);

  cityController.text = sanitizeValue(profile.city);
  lgaController.text = sanitizeValue(profile.district);
  streetAddressController.text = sanitizeValue(profile.address);

  selectedState =
      profile.state?.toLowerCase() == 'unknown' ? null : profile.state;
}






void prepareRequestData() {
  final profileId = _authController.profileSubscription.profileId;

  updateProfileRequestData = GetProfileModel(
    profileId: profileId,
    firstName: firstNameController.text,
    surname: lastNameController.text,
    email: emailController.text,
    phoneNumber: processPhoneNumber(phoneNumberController.text),
    city: cityController.text,
    district: lgaController.text,
    state: selectedState,
    address: streetAddressController.text,
  );
}

 @override
void initState() {
  super.initState();

  // Fetch profile first
  _authController.getProfileDetails(
    onsucess: () {
      assignDetails(); 
       _kycLoaded = true;      // populate controllers AFTER data arrives
      setState(() {});   // refresh UI
    },
  );

  WidgetsBinding.instance.addPostFrameCallback((_) {
    _kycController.getBusinessKYC(
      onsuccess: () {
        // Lock fields immediately if status is PENDING or APPROVED
        if (_kycController.kyc.approvalStatus == 'PENDING' ||
            _kycController.kyc.approvalStatus == 'APPROVED') {
          _isLocked = true;
        }
        assignDetails();
        setState(() {});
      },
    );
  });
}



  void onSuccess() {
    assignDetails();
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    cityController.dispose();
    lgaController.dispose();
    streetAddressController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _authController.isLoading.value,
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
          body: SafeArea(
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.all(5),
                 
           child: AbsorbPointer(
  absorbing: _isLocked,     
child: Form(
  key: _formKey,
  child: Column(
    children: [
      const SizedBox(height: 10),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '1 of 5 complete',
            style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
          ),
          Text(
            'Step 1/5',
            style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
          ),
        ],
      ),
      const SizedBox(height: 10),
      LinearProgressBar(
        maxSteps: 5,
        
        progressColor: kPrimaryColor,
        backgroundColor: Colors.grey,
        currentStep: 1,
      ),
      Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Profile Information',
              style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const SizedBox(height: 20),

            // 🔒 First Name
            LabelTextFormField(
              controller: firstNameController,
              labelText: 'First Name',
              hintText: 'John',
              readOnly: true,
              labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
              validator: (value) => value!.isEmpty ? 'First Name is required!' : null,
            ),
            const SizedBox(height: 10),

            // 🔒 Last Name
            LabelTextFormField(
              controller: lastNameController,
              labelText: 'Last Name',
              hintText: 'Able',
              readOnly: true,
              labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
              validator: (value) => value!.isEmpty ? 'Last Name is required!' : null,
            ),
            const SizedBox(height: 10),

            // 🔒 Email
            LabelTextFormField(
              controller: emailController,
              labelText: 'Email',
              hintText: 'ayenibolaji07@gmail.com',
              readOnly: true,
              labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
              validator: (value) => value!.isEmpty ? 'Email is required!' : null,
            ),
            const SizedBox(height: 10),

            // 🔒 Phone
            LabelTextFormField(
              controller: phoneNumberController,
              labelText: 'Phone Number',
              hintText: '08089474706',
              readOnly: true,
              maxLength: 13,
              keyboardType: TextInputType.number,
              labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
              validator: (value) => value!.isEmpty ? 'Phone Number is required!' : null,
            ),
            const SizedBox(height: 10),

            // 🔒 State Dropdown
            fieldLabel('State', true, true),
            DropdownButtonFormField2<String>(
              value: selectedState,
              decoration: InputDecoration(
                isDense: true,
                contentPadding: const EdgeInsets.all(15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                ),
              ),
              isExpanded: true,
              hint: const Text('Select Your State', style: TextStyle(fontSize: 14, color: Colors.grey)),
              items: nigeriaStates
                  .map((item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(item, style: const TextStyle(fontSize: 14, color: Colors.black)),
                      ))
                  .toList(),
              validator: (value) => value == null || value.isEmpty ? 'Please select state.' : null,
             onChanged: isLocked
    ? null
    : (value) {
        setState(() => selectedState = value);
      },


              onSaved: (value) => selectedState = value,
            ),
            const SizedBox(height: 10),

            // 🔒 City
            LabelTextFormField(
              controller: cityController,
              labelText: 'City',
              hintText: 'Ojota',
             readOnly: isLocked,
              labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
              validator: (value) => value!.isEmpty ? 'City is required!' : null,
            ),
            const SizedBox(height: 10),

            // 🔒 LGA
            LabelTextFormField(
              controller: lgaController,
              labelText: 'Local Government Area',
              hintText: 'LGA',
              readOnly: isLocked,
              labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
              validator: (value) => value!.isEmpty ? 'LGA is required!' : null,
            ),
            const SizedBox(height: 10),

            // 🔒 Street Address
            LabelTextFormField(
              controller: streetAddressController,
              labelText: 'Street Adress',
              hintText: '06 Humelu Street',
              readOnly: isLocked,
              labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
              validator: (value) => value!.isEmpty ? 'Street Adress is required!' : null,
            ),
            const SizedBox(height: 30),

            // 🔒 Save & Continue Button
           BtnElevated(
  child: const Text('Save & Continue'),
  onPressed: () {
    if (_kycController.kyc.approvalStatus == 'PENDING' ||
        _kycController.kyc.approvalStatus == 'APPROVED') {
      showSnackBar(
        title: 'Info',
        content: 'Your KYC Status is ${_kycController.kyc.approvalStatus}',
      );
      return;
    }

    // Trigger form validation
    if (!_formKey.currentState!.validate()) {
      showSnackBar(
        title: 'Error',
        content: 'Please fill all mandatory fields',
      );
      return;
    }

    // Save dropdown value
    _formKey.currentState!.save();

    prepareRequestData();

    if (updateProfileRequestData != null) {
      _authController.updatePersonalProfile(
        requestData: updateProfileRequestData!,
        onSuccess: () => Get.to(() => const ContactVerification()),
      );
    }
  },
),

            const SizedBox(height: 20),
          ],
        ),
      ),
    ],
  ),
),

           ),
                     )
              ],
            ),
          ),
        ),
      ),
    );
  }

  String processPhoneNumber(String input) {
    // Check if the number starts with "080", "070", "090", etc., and convert it to international format
    if (input.startsWith('0') && input.length == 11) {
      return '234${input.substring(1)}';
    }
    // If the input starts with "234" and has the correct length, return it as is
    else if (input.startsWith('234') && input.length == 13) {
      return input;
    }
    // For any other input, simply return it
    else {
      return input;
    }
  }
}

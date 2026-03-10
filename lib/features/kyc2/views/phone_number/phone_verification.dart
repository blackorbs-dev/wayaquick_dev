// // ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, body_might_complete_normally_nullable, prefer_typing_uninitialized_variables, avoid_init_to_null, avoid_print

// import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:wayaquick/app/wayabank/core_config/helpers/all_config.dart';
// import 'package:wayaquick/app/wayabank/core_config/components/textfield.dart';
// import 'package:wayaquick/app/wayabank/features/auth/controller/auth_controller.dart';
// import 'package:wayaquick/app/wayabank/features/kyc/controller/kyc_controller.dart';

// class PhoneVerification extends StatefulWidget {
//   const PhoneVerification({Key? key}) : super(key: key);

//   @override
//   State<PhoneVerification> createState() => _PhoneVerificationState();
// }

// class _PhoneVerificationState extends State<PhoneVerification> {
//   String? selectedValue;
//   final TextEditingController numberOrEmail = TextEditingController();

//   bool obscurePassword = false;

//   final _formKey = GlobalKey<FormState>();
//   final _kycController = Get.find<KYCController>();
//   final _authController = Get.find<AuthControllerWayaBank>();
//   @override
//   void initState() {
//     super.initState();
//     numberOrEmail.text = _authController.userModel.phoneNumber ?? '';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => BlurryModalProgressHUD(
//         inAsyncCall: _kycController.isLoading.value,
//         child: Scaffold(
//           backgroundColor: Colors.white,
//           appBar: AppBar(
//             title: Text('Phone Verfication'),
//             foregroundColor: Colors.white,
//             elevation: 1,
//             backgroundColor: primaryColor,
//           ),
//           body: SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15.0),
//               child: Column(
//                 // mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   SizedBox(
//                     height: 60.h,
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       SizedBox(
//                         child: CustomSvg(assetName: verifyOtpTopImage),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   const Text(
//                     'Phone Verification',
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontSize: 24,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 20,
//                   ),
//                   Align(
//                     alignment: Alignment.center,
//                     child: Text(
//                       'Please enter your details, we will send you a verification link to verify your phone',
//                       style: TextStyle(
//                         color: getGreyTextColor(context),
//                         fontWeight: FontWeight.w400,
//                         fontSize: 16,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 40,
//                   ),
//                   Form(
//                     key: _formKey,
//                     child: Column(
//                       children: [
//                         LabelTextFormField(
//                           readOnly: true,
//                           hintText: 'Phone Number',
//                           keyboardType: TextInputType.number,
//                           noBorder: true,
//                           controller: numberOrEmail,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'Please enter your phone number';
//                             }
//                             if (value.length != 13) {
//                               return 'Please enter a valid phone number';
//                             }
//                             return null;
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(
//                     height: 20,
//                   ),
//                   BtnElevated(
//                       child: Text(
//                         'Next',
//                       ),
//                       onPressed: () {
//                         // _kycController.kycVerifyPhoneNumber(numberOrEmail.text);
//                         // if (_formKey.currentState!.validate()) {
//                         //   _kycController
//                         //       .kycVerifyPhoneNumber(numberOrEmail.text);
//                         // }
//                       }),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

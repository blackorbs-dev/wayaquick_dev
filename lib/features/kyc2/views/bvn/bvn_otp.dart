// // ignore_for_file: prefer_const_constructors

// import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:wayaquick/app/wayabank/core_config/helpers/all_config.dart';
// import 'package:wayaquick/app/wayabank/features/auth/controller/auth_controller.dart';
// import 'package:wayaquick/app/wayabank/features/auth/views/forgot_password/change_password.dart';
// import 'package:wayaquick/app/wayabank/features/kyc/views/bvn/bvn_verfifcation_success.dart';
// import 'package:wayaquick/app/wayabank/features/kyc/views/email/email_verfifcation_success.dart';
// import 'package:wayaquick/app/wayabank/features/kyc/views/phone_number/phone_verfifcation_success.dart';

// import '../../controller/kyc_controller.dart';

// class BVNOTPScreen extends StatefulWidget {
//   const BVNOTPScreen({
//     Key? key,
//   }) : super(key: key);

//   @override
//   State<BVNOTPScreen> createState() => _BVNOTPScreenState();
// }

// class _BVNOTPScreenState extends State<BVNOTPScreen> {
//   final TextEditingController _otpPinController = TextEditingController();
//   final _authController = Get.find<AuthControllerWayaBank>();
//   final _kycController = Get.find<KYCController>();

//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => BlurryModalProgressHUD(
//         inAsyncCall: _kycController.isLoading.value,
//         child: Scaffold(
//           appBar: AppBar(
//             elevation: 0.5,
//             foregroundColor: Colors.black,
//             backgroundColor: Colors.white,
//           ),
//           backgroundColor: Colors.white,
//           body: SafeArea(
//               child: Padding(
//             padding: const EdgeInsets.only(left: 20.0, right: 20, bottom: 50),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     SizedBox(
//                       child: CustomSvg(assetName: verifyOtpTopImage),
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: 20.h,
//                 ),
//                 Align(
//                   alignment: Alignment.center,
//                   child: const Text(
//                     'Verify your Account',
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontSize: 24,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 15,
//                 ),
//                 Text(
//                   'A one time verification code has been sent to your number',
//                   style: TextStyle(
//                     color: getGreyTextColor(context),
//                     fontWeight: FontWeight.w400,
//                     fontSize: 16,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(
//                   height: 40,
//                 ),
//                 CustomOtpField(
//                   radius: 0,
//                   obscureText: true,
//                   length: 6,
//                   pinController: _otpPinController,
//                 ),
//                 const SizedBox(
//                   height: 40,
//                 ),
//                 BtnElevated(
//                     child: Text(
//                       'Verify',
//                     ),
//                     onPressed: () {
//                       Get.to(() => BVNVerificationSuccess());
//                       if (_otpPinController.text.length == 6) {
//                         // _kycController.kycVerifyBVNOTP(_otpPinController.text);
//                         // Get.to(() => EmailVerificationSuccess());
//                       }
//                     }),
//                 const SizedBox(
//                   height: 20,
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     // _kycController.bvnKycResendOtp();
//                     otpSent(context);
//                   },
//                   child: Align(
//                     alignment: Alignment.center,
//                     child: Text(
//                       'Resend OTP',
//                       style: TextStyle(
//                           color: primaryColor,
//                           fontWeight: FontWeight.w500,
//                           fontSize: 14),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           )),
//         ),
//       ),
//     );
//   }

//   void otpSent(context) {
//     showDialog(
//         context: context,
//         builder: (_) => AlertDialog(
//               shape: const RoundedRectangleBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(10.0))),
//               content: Builder(
//                 builder: (context) {
//                   // Get available height and width of the build area of this widget. Make a choice depending on the size.
//                   var height = MediaQuery.of(context).size.height;
//                   var width = MediaQuery.of(context).size.width;

//                   return SizedBox(
//                       height: height * 0.15,
//                       width: width * 0.5,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           CustomSvg(
//                             assetName: success,
//                           ),
//                           const SizedBox(
//                             height: 10,
//                           ),
//                           const Text(
//                             'OTP has been sent succesfully',
//                             style: TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w600),
//                           )
//                         ],
//                       ));
//                 },
//               ),
//             ));
//   }
// }

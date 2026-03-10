// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:wayaquick/app/wayabank/core_config/helpers/all_config.dart';
// import 'package:wayaquick/app/wayabank/core_config/components/bottom_navbar.dart';
// import 'package:wayaquick/app/wayabank/features/auth/controller/auth_controller.dart';
// import 'package:wayaquick/app/wayabank/features/kyc/controller/kyc_controller.dart';

// class PhoneVerifcationSuccess extends StatefulWidget {
//   @override
//   const PhoneVerifcationSuccess({Key? key}) : super(key: key);

//   @override
//   State<PhoneVerifcationSuccess> createState() =>
//       _PhoneVerifcationSuccessState();
// }

// class _PhoneVerifcationSuccessState extends State<PhoneVerifcationSuccess> {
//   final verificationOtpController = TextEditingController();

//   // final introdata = GetStorage();

//   final _kycController = Get.find<KYCController>();
//   final _authController = Get.find<AuthControllerWayaBank>();

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SizedBox(
//           width: 1.sw,
//           height: 1.sh,
//           child: Padding(
//             padding: EdgeInsets.only(
//               left: size16.w,
//               right: size16.w,
//             ),
//             child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       SizedBox(
//                         child: CustomSvg(assetName: verifyOtpTopImage),
//                       ),
//                     ],
//                   ),
//                   SizedBox(
//                     height: 20.h,
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text('Successful',
//                           textAlign: TextAlign.center,
//                           style: theme.of(context)
//                               .textTheme
//                               .headlineSmall!
//                               .copyWith(
//                                   fontWeight: FontWeight.bold,
//                                   color: getTextColor(context)))
//                     ],
//                   ),
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                   Wrap(children: [
//                     Text('Your phone number have been verified Successfully ',
//                         textAlign: TextAlign.center,
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: theme.of(context).textTheme.bodyLarge!.copyWith(
//                             fontWeight: FontWeight.normal,
//                             color: getGreyTextColor(context))),
//                   ]),
//                   SizedBox(
//                     height: 25.h,
//                   ),
//                   SizedBox(
//                     height: size20.h,
//                   ),
//                   BtnElevated(
//                       child: Text(
//                         'Back to home',
//                         style: theme.of(context).textTheme.bodyLarge!.copyWith(
//                             fontWeight: FontWeight.bold,
//                             color: brandColorLight),
//                       ),
//                       onPressed: () {
//                         _authController.isphoneVerified.value = true;
//                         Get.offAll(() => const BottomBar());
//                       }),
//                 ]),
//           ),
//         ),
//       ),
//     );
//   }
// }

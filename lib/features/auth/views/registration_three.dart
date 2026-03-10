// // ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, non_constant_identifier_names, unused_field, avoid_print

// import 'package:flutter/material.dart';
// import 'package:freshchat_sdk/freshchat_sdk.dart';
// import 'package:get/get.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:wayaquick/core/widgets/custom_button.dart';
// import 'package:wayaquick/core/widgets/textform_field.dart';
// import 'package:wayaquick/constants/colors.dart';
// import 'package:wayaquick/features/auth/controller/auth_controller.dart';
// import 'package:wayaquick/features/auth/model/reg_model.dart';
// import 'package:wayaquick/features/terms_and_condition/privacy.dart';
// import 'package:wayaquick/features/terms_and_condition/term_and_conditions.dart';

// import '../../../core/theme/app_color.dart';
// import '../../../core/helpers/assets.dart';
// import '../../../core/helpers/custom_svg.dart';
// import '../../../constants/dark_mode_helper.dart';
// import '../../settings/views/support.dart';
// import 'login.dart';

// class RegistrationScreenThree extends StatefulWidget {
//   const RegistrationScreenThree({Key? key, required this.regModel}) : super(key: key);
//   final RegistrationModel regModel;

//   @override
//   State<RegistrationScreenThree> createState() => _RegistrationScreenThreeState();
// }

// class _RegistrationScreenThreeState extends State<RegistrationScreenThree> {
//   final _formKey = GlobalKey<FormState>();

//   final _authController = Get.find<WayaQuickAuthController>();
//   final TextEditingController _pswrdController = TextEditingController();
//   final TextEditingController _confirmPswrdController = TextEditingController();
//   bool terms = false;
//   bool obscurePassword = false;
//   RegExp pass_valid = RegExp(r"(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)");
//   double password_strength = 0;

//   bool validatePassword(String pass) {
//     String _password = pass.trim();
//     if (_password.isEmpty) {
//       setState(() {
//         password_strength = 0;
//       });
//     } else if (_password.length < 6) {
//       setState(() {
//         password_strength = 1 / 4;
//       });
//     } else if (_password.length < 8) {
//       setState(() {
//         password_strength = 2 / 4;
//       });
//     } else {
//       if (pass_valid.hasMatch(_password)) {
//         setState(() {
//           password_strength = 4 / 4;
//         });
//         return true;
//       } else {
//         setState(() {
//           password_strength = 3 / 4;
//         });
//         return false;
//       }
//     }
//     return false;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: getAppColor(Colors.white),
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: getAppColor(Colors.white),
//         foregroundColor: getAppColor(Colors.black),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 10.0, top: 20),
//             child: Text(
//               '3/3',
//               style: TextStyle(fontSize: 18),
//             ),
//           )
//         ],
//       ),
//       body: SafeArea(
//         child: ListView(
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15),
//               child: Column(
//                 children: [
//                   CustomSvg(
//                     assetName: wayaQuickLogo,
//                     height: 46,
//                     width: 80,
//                   ),
//                   const SizedBox(
//                     height: 40,
//                   ),
//                   Text(
//                     'Register cont.',
//                     style: TextStyle(
//                       color: getAppColor(Colors.black),
//                       fontSize: 24,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 40,
//                   ),
//                   LabelTextFormField(
//                     isAsterikRequired: false,
//                     labelText: 'Referral Code',
//                   ),
//                   Form(
//                     key: _formKey,
//                     child: Column(
//                       children: [
//                         LabelTextFormField(
//                           controller: _pswrdController,
//                           onChanged: (val) {
//                             validatePassword(val);
//                           },
//                           validator: (value) {
//                             if (value == '') {
//                               return "Please enter password";
//                             } else {
//                               //call function to check password
//                               bool result = validatePassword(value!);
//                               if (result) {
//                                 return null;
//                               } else {
//                                 return " Password should contain Capital, small letter & Number & Special";
//                               }
//                             }
//                           },
//                           obscureText: !obscurePassword,
//                           labelText: 'Create Password',
//                           suffixIcon: IconButton(
//                             icon: Icon(obscurePassword ? Icons.visibility : Icons.visibility_off,
//                                 color: kOnboardingColor2),
//                             onPressed: () {
//                               setState(() {
//                                 obscurePassword = !obscurePassword;
//                               });
//                             },
//                           ),
//                         ),
//                         LabelTextFormField(
//                           obscureText: !obscurePassword,
//                           labelText: 'Confirm Password',
//                           suffixIcon: IconButton(
//                             icon: Icon(obscurePassword ? Icons.visibility : Icons.visibility_off,
//                                 color: kOnboardingColor2),
//                             onPressed: () {
//                               setState(() {
//                                 obscurePassword = !obscurePassword;
//                               });
//                             },
//                           ),
//                           validator: (value) {
//                             if (value == '') {
//                               return "Please enter your password again";
//                             } else {
//                               if (_pswrdController.text == _confirmPswrdController.text) {
//                                 return null;
//                               } else {
//                                 return 'Password do not match';
//                               }
//                             }
//                           },
//                           controller: _confirmPswrdController,
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   LinearProgressIndicator(
//                     value: password_strength,
//                     backgroundColor: Colors.grey[300],
//                     minHeight: 5,
//                     color: password_strength <= 1 / 4
//                         ? Colors.red
//                         : password_strength == 2 / 4
//                             ? Colors.yellow
//                             : password_strength == 3 / 4
//                                 ? Colors.blue
//                                 : kPrimaryColor,
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   Row(
//                     children: [
//                       Checkbox(
//                           activeColor: primaryColor,
//                           value: terms,
//                           onChanged: (bool? val) {
//                             setState(() {
//                               terms = val!;
//                             });
//                           }),
//                       // SizedBox(
//                       //   width: 10,
//                       // ),
//                       Expanded(
//                         child: GestureDetector(
//                           onTap: () {
//                             Get.to(() => PrivacyScreen());
//                           },
//                           child: RichText(
//                             textAlign: TextAlign.justify,
//                             text: TextSpan(
//                               text:
//                                   'I consent to the collection and processing of my personal data in line with data regulations as described in the',
//                               style: TextStyle(color: kOnboardingColor2, fontSize: 11),
//                               children: <TextSpan>[
//                                 TextSpan(
//                                     text: ' Wayaquick Privacy Policy',
//                                     style: TextStyle(
//                                         decoration: TextDecoration.underline, color: kPrimaryColor, fontSize: 11))
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   Obx(
//                     () => NormalButtonWidget(
//                         loading: _authController.isLoading.value,
//                         buttonText: 'Next',
//                         width: double.infinity,
//                         onpressed: () {
//                           //Get.to(() => OtpScreen(email: widget.regModel.email!));
//                           if (_formKey.currentState!.validate() && terms) {
//                             widget.regModel.password = _pswrdController.text;
//                             print(widget.regModel.toJson());

//                             _authController.register(data: widget.regModel);
//                           }
//                         }),
//                   ),
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       Get.to(() => TermsAndCondition());
//                     },
//                     child: RichText(
//                       textAlign: TextAlign.justify,
//                       text: TextSpan(
//                         text: 'By clicking the “Create your account” button, you agree to ',
//                         style: TextStyle(color: kOnboardingColor2, fontSize: 12),
//                         children: <TextSpan>[
//                           TextSpan(
//                               text: 'Wayaquick’s terms of acceptable use.',
//                               style: TextStyle(
//                                 color: kPrimaryColor,
//                                 fontSize: 12,
//                                 decoration: TextDecoration.underline,
//                               ))
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
//       floatingActionButton: Hero(
//         tag: 'support',
//         child: Material(
//           color: Colors.transparent,
//           child: Container(
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(180),
//               color: kPrimaryColor,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.2),
//                   spreadRadius: 5,
//                   blurRadius: 7,
//                   offset: const Offset(0, 3), // changes position of shadow
//                 ),
//               ],
//             ),
//             child: Padding(
//               padding: const EdgeInsets.only(top: 8, bottom: 8, right: 10, left: 10),
//               child: InkWell(
//                 onTap: () {
//                   Get.bottomSheet(
//                       SupportBottomSheet(
//                         onFirstTap: () {
//                           Freshchat.showConversations();
//                         },
//                         onSecondTap: () async {
//                           var phone = "tel:+23413300359";
//                           Uri uri = Uri.parse(phone);
//                           if (await canLaunchUrl(uri)) {
//                             launchUrl(uri);
//                           }
//                         },
//                         onThirdTap: () {
//                           // const url =
//                           //     "https://wayalinks.freshdesk.com/support/home";
//                           // var encoded = Uri.encodeFull(url);
//                           // _authController.launchURL(encoded);
//                           Get.to(() => const TicketSupport());
//                         },
//                       ),
//                       isScrollControlled: true);
//                   //
//                 },
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(Icons.contact_support_rounded, size: 20, color: getAppColor(Colors.white)),
//                     const SizedBox(width: 4),
//                     Text(
//                       'Support',
//                       style: TextStyle(
//                         color: getAppColor(Colors.white),
//                         fontWeight: FontWeight.normal,
//                         fontSize: 16,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

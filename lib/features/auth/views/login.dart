
// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, body_might_complete_normally_nullable, prefer_typing_uninitialized_variables, avoid_init_to_null
import 'dart:io' as io;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:salesiq_mobilisten/launcher.dart';
import 'package:salesiq_mobilisten/salesiq_mobilisten.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/views/forgot_password.dart';
import 'package:wayaquick/features/auth/views/signup_business_one.dart';
import 'package:wayaquick/features/settings/views/support.dart';

import '../../../core/Theme/app_color.dart';
import '../../../core/Theme/app_style.dart';
import '../../../constants/dark_mode_helper.dart';

class Login extends StatefulWidget {
  const Login({
    Key? key,
  }) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final introdata = GetStorage();

  String? selectedValue;
  final TextEditingController numberOrEmail = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool obscurePassword = false;

  final _formKey = GlobalKey<FormState>();
  final _authController = Get.find<WayaQuickAuthController>();

  @override
  void initState() {
    initMobiListen(showChat: true);
    numberOrEmail.text = introdata.read('lastLoginEmail') ?? '';
    super.initState();
  }

  // @override
  // void dispose() {
  //   ZohoSalesIQ.launcher.show(VisibilityMode.never);
  //   super.dispose();
  // }
  //   numberOrEmail.text = introdata.read('lastLoginEmail') ?? '';
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: getAppColor(AppColors.background),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: getAppColor(AppColors.background),
        systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            statusBarBrightness: Brightness.dark,
            systemNavigationBarColor: getAppColor(AppColors.background),
            systemNavigationBarIconBrightness: Brightness.dark),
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
                      height: 70,
                    ),
                    Text(
                      'Welcome Back',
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
                        LabelTextFormField(
                          keyboardType: TextInputType.number,
                          hintText: 'Login ID',
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          hintStyle: TextStyle(fontSize: 14, color: Colors.black54),
                          noBorder: true,
                          controller: numberOrEmail,
                          validator: (value) {
                            if (value != '') {
                              return null;
                            } else {
                              return "field cannot be empty";
                            }
                          },
                        ),
                      ],
                    ),
                    LabelTextFormField(
                      hintText: 'Password',
                      hintStyle: TextStyle(fontSize: 14, color: Colors.black54),
                      noBorder: true,
                      // labelText: 'Password',
                      controller: _password,
                      obscureText: !obscurePassword,
                      validator: (value) {
                        if (value != '') {
                          return null;
                        } else {
                          return "Password cannot be empty";
                        }
                      },
                      suffixIcon: IconButton(
                        icon: Icon(obscurePassword ? Icons.visibility : Icons.visibility_off, color: kOnboardingColor2),
                        onPressed: () {
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Obx(
                      () => NormalButtonWidget(
                          loading: _authController.isLoading.value,
                          buttonText: 'Login',
                          width: double.infinity,
                          onpressed: () {
                            if (_formKey.currentState!.validate()) {
                              _authController.generateLoginOtp(
                                  context: context, emailOrPhone: numberOrEmail.text, password: _password.text);
                            }
                          }),
                    ),
                    SizedBox(
                      height: 40,
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => ForgotPassword());
                      },
                      child: Text(
                        'Forgot Password?',
                        style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.w500, fontSize: 14),
                      ),
                    ),
                    SizedBox(
                      
                      height: 30,
                    ),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          Get.to(() => const BusinessSignUpOne());
                        },
                        child: RichText(
                          text: TextSpan(
                            text: 'Don\'t have an account?',
                            style: TextStyle(color: kOnboardingColor2, fontSize: 15),
                            children: <TextSpan>[
                              TextSpan(
                                  text: ' Sign up now',
                                  style: TextStyle(
                                      decoration: TextDecoration.underline, color: kPrimaryColor, fontSize: 15))
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    if (_authController.introdata.read("password1").toString() != "null")
                      GestureDetector(
                        onTap: () {
                          _authController.biometricLogin(context);
                        },
                        child: Icon(
                          Icons.fingerprint_outlined,
                          size: 70,
                          color: getAppColor(AppColors.grayColor),
                        ),
                      ),

                    /*GestureDetector(
                    onTap: () async {
                        // final isAuthenticated = await _authController.authenticate();
                        // if(isAuthenticated){
                        //   Get.to(WayaGetStarted());
                        // } else {
                        //
                        // }
                      },
                      child:CustomSvg(assetName: biometricsSvg,
                        height: 60,
                        width: 60,),
                    ),*/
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
                          //Freshchat.showConversations();
                        },
                        onSecondTap: () async {
                          var phone = "tel:+23413300359";
                          Uri uri = Uri.parse(phone);
                          if (await canLaunchUrl(uri)) {
                            launchUrl(uri);
                          }
                        },
                        onThirdTap: () {
                          Get.to(() => const TicketSupport());
                          // const url =
                          //     "https://wayalinks.freshdesk.com/support/home";
                          // var encoded = Uri.encodeFull(url);
                          // _authController.launchURL(encoded);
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

 Future<void> initMobiListen({bool showChat = false}) async {
  try {
    LauncherProperties launcherProperties = LauncherProperties(LauncherMode.floating);
    if (io.Platform.isAndroid) {
      launcherProperties.y = -150;
      ZohoSalesIQ.setLauncherPropertiesForAndroid(launcherProperties);
      ZohoSalesIQ.syncThemeWithOSForAndroid(false);
      ZohoSalesIQ.setThemeForAndroid('#FF5D2E');
    }

    launcherProperties.horizontalDirection = Horizontal.left;

    // Set your keys
    String appKey = io.Platform.isIOS
        ? "IOS_APP_KEY"
        : "ANDROID_APP_KEY";
    String accessKey = io.Platform.isIOS
        ? "IOS_ACCESS_KEY"
        : "ANDROID_ACCESS_KEY";

    // Wait for initialization to complete
    await ZohoSalesIQ.init(appKey, accessKey);
    if (kDebugMode) print("Zoho initialized successfully");

    // Safe to call these now
    ZohoSalesIQ.setLanguage("en");
    ZohoSalesIQ.enableInAppNotification();
    ZohoSalesIQ.setFAQVisibility(true);
    ZohoSalesIQ.setChatTitle("Chat with us now");
    ZohoSalesIQ.setRatingVisibility(true);

    if (io.Platform.isAndroid) {
      ZohoSalesIQ.launcher.show(VisibilityMode.always);
      ZohoSalesIQ.showOperatorImageInChat(true);
    }

    int unreadCount = await ZohoSalesIQ.chatUnreadCount;
    await ZohoSalesIQ.getArticleCategories();
    if (kDebugMode) print("Unread chats: $unreadCount");
  } catch (e) {
    if (kDebugMode) print("Zoho initialization failed: $e");
  }
}

}

class CustomDialog extends StatefulWidget {
  const CustomDialog({super.key});

  @override
  State<CustomDialog> createState() => _CustomDialogState();
}

class _CustomDialogState extends State<CustomDialog> {
  final TextEditingController _textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '2FA Enabled',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20.0,
              ),
            ),
            SizedBox(height: 10.0),
            Text(
              'OTP has been sent to your email and phone number',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12,
              ),
            ),
            SizedBox(height: 10.0),
            TextField(
              controller: _textEditingController,
              maxLength: 6,
              keyboardType: TextInputType.number,
              style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500),
              decoration: InputDecoration(
                hintText: 'Type here...',
              ),
            ),
            SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Cancel'),
                ),
                SizedBox(width: 10.0),
                ElevatedButton(
                  onPressed: () {
                    if (_textEditingController.text.length == 6) {
                      String otp = _textEditingController.text;
                      Navigator.pop(context, otp);
                    }
                  },
                  child: Text('Submit'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SupportBottomSheet extends StatelessWidget {
  const SupportBottomSheet(
      {Key? key,
      required this.onFirstTap,
      required this.onSecondTap,
      this.showSecondButton = true,
      required this.onThirdTap})
      : super(key: key);

  final Function onFirstTap;
  final Function onSecondTap;
  final Function onThirdTap;
  final bool showSecondButton;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ));

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
          systemNavigationBarColor: getAppColor(AppColors.background),
          systemNavigationBarIconBrightness: Brightness.light),
      child: Container(
        decoration: BoxDecoration(
          color: getAppColor(AppColors.background),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: Get.height * 0.01,
                ),
                // BottomSheetButton(
                //     icon: Icons.messenger_rounded,
                //     title: "Send us a message",
                //     subtitle: "Talk to a customer service representative",
                //     onTap: () {
                //       Get.back();
                //       onFirstTap();
                //     }),
                BottomSheetButton(
                    icon: Icons.call_rounded,
                    title: "Make a phone call",
                    subtitle: "Call customer service directly",
                    onTap: () {
                      Get.back();
                      onSecondTap();
                    }),
                BottomSheetButton(
                    icon: Icons.error,
                    title: "Support",
                    subtitle: "Browse articles, faqs or submit tickets",
                    onTap: () {
                      Get.back();
                      onThirdTap();
                    }),
                SizedBox(
                  height: Get.height * 0.01,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// class BottomSheetButton extends StatelessWidget {
//   const BottomSheetButton({
//     Key? key,
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     required this.onTap,
//   }) : super(key: key);

//   final IconData icon;
//   final String title;
//   final String subtitle;
//   final Function onTap;

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         onTap();
//       },
//       child: Padding(
//         padding: EdgeInsets.only(
//             left: Get.width * 0.025,
//             right: Get.width * 0.025,
//             top: Get.height * 0.01,
//             bottom: Get.height * 0.01),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               padding: EdgeInsets.all(Get.width * 0.030),
//               decoration: BoxDecoration(
//                 color: AppColors.fadedBlue,
//                 borderRadius: BorderRadius.circular(50),
//               ),
//               child: Icon(
//                 icon,
//                 color: AppColors.primary,
//                 size: Get.width * 0.040,
//               ),
//             ),
//             SizedBox(width: Get.width * 0.025),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: AppTextStyles.subtitle1.copyWith(
//                     color: getAppColor(Colors.black),
//                     fontWeight: FontWeight.w600,
//                     fontSize: Get.width * 0.04,
//                   ),
//                 ),
//                 SizedBox(
//                   width: Get.width * 0.80,
//                   child: Text(
//                     subtitle,
//                     style: AppTextStyles.subtitle1.copyWith(
//                       color: Colors.grey,
//                       fontSize: Get.width * 0.035,
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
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
//               padding:
//                   const EdgeInsets.only(top: 8, bottom: 8, right: 10, left: 10),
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
//                           const url =
//                               "https://wayalinks.freshdesk.com/support/home";
//                           var encoded = Uri.encodeFull(url);
//                           _authController.launchURL(encoded);
//                         },
//                       ),
//                       isScrollControlled: true);
//                   //
//                 },
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(Icons.contact_support_rounded,
//                         size: 20, color: getAppColor(Colors.white)),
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

// class CustomDialog extends StatefulWidget {
//   const CustomDialog({super.key});

//   @override
//   State<CustomDialog> createState() => _CustomDialogState();
// }

// class _CustomDialogState extends State<CustomDialog> {
//   final TextEditingController _textEditingController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Dialog(
//       child: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               '2FA Enabled',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 20.0,
//               ),
//             ),
//             SizedBox(height: 10.0),
//             Text(
//               'OTP has been sent to your email and phone number',
//               style: TextStyle(
//                 fontWeight: FontWeight.w400,
//                 fontSize: 12,
//               ),
//             ),
//             SizedBox(height: 10.0),
//             TextField(
//               controller: _textEditingController,
//               maxLength: 6,
//               keyboardType: TextInputType.number,
//               style: TextStyle(
//                   color: Colors.black,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500),
//               decoration: InputDecoration(
//                 hintText: 'Type here...',
//               ),
//             ),
//             SizedBox(height: 20.0),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 TextButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   child: Text('Cancel'),
//                 ),
//                 SizedBox(width: 10.0),
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_textEditingController.text.length == 6) {
//                       String otp = _textEditingController.text;
//                       Navigator.pop(context, otp);
//                     }
//                   },
//                   child: Text('Submit'),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class SupportBottomSheet extends StatelessWidget {
//   const SupportBottomSheet(
//       {Key? key,
//       required this.onFirstTap,
//       required this.onSecondTap,
//       this.showSecondButton = true,
//       required this.onThirdTap})
//       : super(key: key);

//   final Function onFirstTap;
//   final Function onSecondTap;
//   final Function onThirdTap;
//   final bool showSecondButton;
//   @override
//   Widget build(BuildContext context) {
//     SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//     ));

//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: SystemUiOverlayStyle(
//           statusBarColor: Colors.transparent,
//           statusBarIconBrightness: Brightness.light,
//           statusBarBrightness: Brightness.light,
//           systemNavigationBarColor: getAppColor(AppColors.background),
//           systemNavigationBarIconBrightness: Brightness.light),
//       child: Container(
//         decoration: BoxDecoration(
//           color: getAppColor(AppColors.background),
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(20),
//             topRight: Radius.circular(20),
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 SizedBox(
//                   height: Get.height * 0.01,
//                 ),
//                 BottomSheetButton(
//                     icon: Icons.messenger_rounded,
//                     title: "Send us a message",
//                     subtitle: "Talk to a customer service representative",
//                     onTap: () {
//                       Get.back();
//                       onFirstTap();
//                     }),
//                 BottomSheetButton(
//                     icon: Icons.call_rounded,
//                     title: "Make a phone call",
//                     subtitle: "Call customer service directly",
//                     onTap: () {
//                       Get.back();
//                       onSecondTap();
//                     }),
//                 BottomSheetButton(
//                     icon: Icons.error,
//                     title: "Support",
//                     subtitle: "Browse articles, faqs or submit tickets",
//                     onTap: () {
//                       Get.back();
//                       onThirdTap();
//                     }),
//                 SizedBox(
//                   height: Get.height * 0.01,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class BottomSheetButton extends StatelessWidget {
  const BottomSheetButton({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  }) : super(key: key);

  final IconData icon;
  final String title;
  final String subtitle;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Padding(
        padding: EdgeInsets.only(
            left: Get.width * 0.025, right: Get.width * 0.025, top: Get.height * 0.01, bottom: Get.height * 0.01),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(Get.width * 0.030),
              decoration: BoxDecoration(
                color: AppColors.fadedBlue,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: Get.width * 0.040,
              ),
            ),
            SizedBox(width: Get.width * 0.025),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.subtitle1.copyWith(
                    color: getAppColor(Colors.black),
                    fontWeight: FontWeight.w600,
                    fontSize: Get.width * 0.04,
                  ),
                ),
                SizedBox(
                  width: Get.width * 0.80,
                  child: Text(
                    subtitle,
                    style: AppTextStyles.subtitle1.copyWith(
                      color: Colors.grey,
                      fontSize: Get.width * 0.035,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

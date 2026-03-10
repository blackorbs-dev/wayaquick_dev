// // ignore_for_file: avoid_print

// import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:wayaquick/app/wayabank/core_config/helpers/all_config.dart';
// import 'package:wayaquick/app/wayabank/core_config/components/textfield.dart';
// import 'package:wayaquick/app/wayabank/features/auth/controller/auth_controller.dart';
// import 'package:wayaquick/app/wayabank/features/kyc/controller/kyc_controller.dart';

// import '../../../../core_config/components/dialogs.dart';
// import 'bvn_otp.dart';

// class BVNVerification extends StatefulWidget {
//   const BVNVerification({super.key});

//   @override
//   State<BVNVerification> createState() => _BVNVerificationState();
// }

// class _BVNVerificationState extends State<BVNVerification> {
//   final TextEditingController _bvnController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();

//   final TextEditingController dateinput = TextEditingController();
//   final TextEditingController _lastNameController = TextEditingController();
//   final _authController = Get.find<AuthControllerWayaBank>();
//   final _kycController = Get.find<KYCController>();

//   final _formKey = GlobalKey<FormState>();

//   @override
//   void initState() {
//     WidgetsBinding.instance.addPostFrameCallback((_) async {
//        showbvndialog();

//     });
//     super.initState();
//   }

//   void showbvndialog() {
//     infoDialog(
//         context: context,
//         message:
//             'We only to need to access to your Full name, phone number and Date of birth. Linking your BVN doesn’t give WAYA access to your bank information or balances.',
//         title: 'Why we need your BVN ?');
//   }

//   final TextEditingController _dobController = TextEditingController();
//   @override
//   Widget build(BuildContext context) {

//     return Obx(
//       () => BlurryModalProgressHUD(
//         inAsyncCall: _kycController.isLoading.value,
//         child: Scaffold(
//           appBar: AppBar(
//             centerTitle: true,
//             title: const Text('Add BVN'),
//             foregroundColor: Colors.black,
//             elevation: 1,
//             backgroundColor: Colors.white,
//           ),
//           body: Padding(
//             padding: const EdgeInsets.all(20),
//             child: SingleChildScrollView(
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     SizedBox(
//                       height: 25.h,
//                     ),
//                     LabelTextFormField(
//                       maxLength: 11,
//                       helperText: 'Enter your 11 digits BVN Number',
//                       keyboardType: TextInputType.number,
//                       hintText: 'Input your BVN (11 digits)',
//                       noBorder: true,
//                       controller: _bvnController,
//                       validator: (value) {
//                         if (value != '') {
//                           return null;
//                         } else {
//                           return "field cannot be empty";
//                         }
//                       },
//                     ),
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     LabelTextFormField(
//                       maxLength: 11,
//                       helperText:
//                           'This has to be the phone number tied to your BVN',
//                       keyboardType: TextInputType.number,
//                       hintText: 'Phone Number',
//                       noBorder: true,
//                       controller: _phoneController,
//                       validator: (value) {
//                         if (value != '') {
//                           return null;
//                         } else {
//                           return "field cannot be empty";
//                         }
//                       },
//                     ),
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     LabelTextFormField(
//                       readOnly: true,
//                       hintText: 'Enter date of birth',
//                       noBorder: true,
//                       controller: _dobController,
//                       suffixIcon: const Icon(
//                         Icons.calendar_month,
//                       ),
//                       validator: (value) {
//                         if (value != '') {
//                           return null;
//                         } else {
//                           return "field cannot be empty";
//                         }
//                       },
//                       onTap: () async {
//                         DateTime? pickedDate = await showDatePicker(
//                             builder: (context, child) {
//                               return theme(
//                                 data: theme.of(context).copyWith(
//                                   textTheme: const TextTheme(
//                                     bodyText1: TextStyle(fontSize: 10.0),
//                                     //bodyText2: TextStyle(fontSize: 8.0),
//                                   ),
//                                   colorScheme: ColorScheme.light(
//                                     primary:
//                                         primaryColor, // header background color
//                                     onPrimary:
//                                         Colors.black, // header text color
//                                     onSurface: Colors.black, // body text color
//                                   ),
//                                   textButtonTheme: TextButtonThemeData(
//                                     style: TextButton.styleFrom(
//                                       primary: Colors.red, // button text color
//                                     ),
//                                   ),
//                                 ),
//                                 child: child!,
//                               );
//                             },
//                             initialEntryMode: DatePickerEntryMode.calendarOnly,
//                             context: context,
//                             initialDate: DateTime.now(),
//                             firstDate: DateTime(
//                                 1900), //DateTime.now() - not to allow to choose before today.
//                             lastDate: DateTime.now());

//                         if (pickedDate != null) {
//                           print(
//                               pickedDate); //pickedDate output format => 2021-03-10 00:00:00.000
//                           String formattedDate =
//                               DateFormat('yyyy-MM-dd').format(pickedDate);
//                           print(formattedDate);

//                           setState(() {
//                             _dobController.text =
//                                 formattedDate; //set output date to TextField value.
//                           });
//                         } else {
//                           print("Date is not selected");
//                         }
//                       },
//                     ),
//                     const SizedBox(
//                       height: 35,
//                     ),
//                     BtnElevated(
//                         child: Text(
//                           'Next',
//                           style: theme.of(context)
//                               .textTheme
//                               .bodyLarge!
//                               .copyWith(
//                                   fontWeight: FontWeight.bold,
//                                   color: brandColorLight),
//                         ),
//                         onPressed: () {
//                           if (_formKey.currentState!.validate()) {
//                             // _kycController.kycLinkBVN(_bvnController.text,
//                             //     _dobController.text, _phoneController.text);
//                           }
//                         }),
//                     const SizedBox(
//                       height: 30,
//                     ),
//                     const Text(
//                       'Dial *565*0# to get BVN',
//                       style: TextStyle(
//                           color: AppColors.grayColor,
//                           fontWeight: FontWeight.w500,
//                           fontSize: 14),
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

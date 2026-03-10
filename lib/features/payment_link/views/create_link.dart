// // ignore_for_file: prefer_const_constructors

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:wayaquick/core/helpers/all_config.dart';
// import 'package:wayaquick/core/widgets/custom_button.dart';
// import 'package:wayaquick/constants/colors.dart';
// import 'package:wayaquick/features/payment_link/controller/payment_link_controller.dart';
// import 'package:wayaquick/features/payment_link/views/payment_links.dart';

// import '../../../constants/dark_mode_helper.dart';

// class CreateLink extends StatefulWidget {
//   const CreateLink({Key? key}) : super(key: key);

//   @override
//   State<CreateLink> createState() => _CreateLinkState();
// }

// class _CreateLinkState extends State<CreateLink> {
//   final PaymentLinkController _paymentLinkController = Get.put(PaymentLinkController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text(
//           'Payment link',
//           style: theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
//         ),
//         foregroundColor: getAppColor(Colors.white),
//         backgroundColor: theme.of(context).primaryColor,
//         elevation: 0,
//       ),
//       body: Column(
//         children: [
//           Flexible(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CustomSvg(
//                   assetName: wayapayPaymentLinkSvg,
//                   height: Get.height * 0.55,
//                   width: Get.width * 0.8,
//                 ),
//                 SizedBox(
//                   height: 10,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 10.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Align(
//                           alignment: Alignment.center,
//                           child: Text(
//                             'Wayapay web',
//                             style: Get.theme.textTheme.headlineMedium
//                                 ?.copyWith(color: getAppColor(Colors.black), fontSize: 15),
//                           )),
//                       SizedBox(
//                         height: 3,
//                       ),
//                       Align(
//                         alignment: Alignment.center,
//                         child: Container(
//                           width: 50,
//                           color: kPrimaryColor,
//                           height: 3,
//                         ),
//                       ),
//                       Text(
//                         'Payment Links',
//                         style: Get.theme.textTheme.headlineMedium
//                             ?.copyWith(color: getAppColor(Colors.black), fontSize: 20),
//                       ),
//                       SizedBox(
//                         height: 10,
//                       ),
//                       const Text(
//                         'Create and share a Wayapaychat  Payment Link in under a minute with your customers via email, SMS, messenger, chatbot etc.',
//                         textAlign: TextAlign.justify,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20.0),
//             child: NormalButtonWidget(
//                 radius: 15,
//                 buttonText: 'Create Link',
//                 width: double.infinity,
//                 onpressed: () {
//                   Get.to(() => PaymentLinks());
//                 }),
//           ),
//           SizedBox(
//             height: 20,
//           ),
//         ],
//       ),
//     );
//   }
// }

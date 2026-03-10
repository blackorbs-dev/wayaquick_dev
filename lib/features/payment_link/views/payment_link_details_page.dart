// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:saver_gallery/saver_gallery.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/snack_bar.dart';
import 'package:wayaquick/constants/csv_mixin.dart';
import 'package:wayaquick/features/payment_link/model/payment_link_model.dart';

import '../../../core/widgets/elevated_btn.dart';
import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class PaymentLinkDetailsPage extends StatefulWidget with TerminalMixin {
  const PaymentLinkDetailsPage({Key? key, required this.model}) : super(key: key);

  final PaymentLinkModel model;

  @override
  State<PaymentLinkDetailsPage> createState() => _PaymentLinkDetailsPagePageState();
}

class _PaymentLinkDetailsPagePageState extends State<PaymentLinkDetailsPage> {
  ScreenshotController screenshotController = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Payment Link Details'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
        actions: [
          IconButton(
              onPressed: () {
                showFilterBtmsheet();
              },
              icon: Icon(Icons.download, color: getAppColor(Colors.white)))
        ],
      ),
      backgroundColor: getAppColor(Colors.white),
      body: Screenshot(
        controller: screenshotController,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: Get.height * 0.16,
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: getAppColor(Colors.white),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    offset: const Offset(0, 0), // changes position of shadow
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'NGN ${formatMoney(widget.model.payableAmount!.toString())}',
                    style: Get.theme.textTheme.headlineMedium
                        ?.copyWith(fontSize: Get.textScaleFactor * 18, color: getAppColor(Colors.black)),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    'Some information about this payment link',
                    style: Get.theme.textTheme.headlineMedium?.copyWith(
                      color: getAppColor(Colors.black),
                      fontSize: Get.textScaleFactor * 14,
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 15,
            ),
            transactionDetails(),
            SizedBox(
              height: 15,
            ),
            // Flexible(
            //   child: Container(
            //     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            //     decoration: BoxDecoration(
            //       color: getAppColor(Colors.white),
            //       boxShadow: [
            //         BoxShadow(
            //           color: Colors.grey.withOpacity(0.2),
            //           spreadRadius: 1,
            //           blurRadius: 4,
            //           offset: const Offset(0, 2), // changes position of shadow
            //         ),
            //       ],
            //       borderRadius: BorderRadius.only(
            //         topLeft: Radius.circular(15),
            //         topRight: Radius.circular(15),
            //       ),
            //     ),
            //     child: Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //         Text(
            //           'Recent payments',
            //           style: Theme.of(context).textTheme.headline4?.copyWith(
            //             fontSize: 15,
            //             color: kPrimaryColor,
            //           ),
            //         ),
            //         Container(
            //           width: 30,
            //           color: kPrimaryColor,
            //           height: 3,
            //         ),
            //         const SizedBox(
            //           height: 10,
            //         ),
            //         Row(
            //           children: [
            //             Icon(Icons.alternate_email),
            //             SizedBox(width: 10,),
            //             Expanded(
            //               child: RichText(
            //                 textAlign: TextAlign.justify,
            //                 text: TextSpan(
            //                   text:
            //                   'This is a summary of this page\'s recent payments. To view and filter all, ',
            //                   style: TextStyle(
            //                       color: getAppColor(Colors.black), fontSize: 12),
            //                   children: <TextSpan>[
            //                     TextSpan(
            //                         text: 'click here',
            //                         style: TextStyle(
            //                             decoration: TextDecoration.underline,
            //                             color: kPrimaryColor,
            //                             fontSize: 12))
            //                   ],
            //                 ),
            //               ),
            //             ),
            //           ],
            //         ),
            //         const Divider(),
            //         Expanded(
            //           child: ListView.separated(
            //             shrinkWrap: true,
            //             separatorBuilder: (context, index) {
            //               return const Divider();
            //             },
            //             itemCount: 0,
            //             itemBuilder: ((context, index) {
            //               return GestureDetector(
            //                 onTap: () {},
            //                 child: ListTile(
            //                   minLeadingWidth: 10,
            //                   visualDensity: const VisualDensity(vertical: -4),
            //                   leading: Padding(
            //                     padding:
            //                     const EdgeInsets.symmetric(vertical: 15.0),
            //                     child: Container(
            //                       height: 10,
            //                       width: 10,
            //                       decoration: const BoxDecoration(
            //                         color: Colors.green,
            //                         shape: BoxShape.circle,
            //                       ),
            //                     ),
            //                   ),
            //                   title: Text(
            //                     'Go Tv Subscriptions',
            //                     style: _textStyle(fontsize: 14),
            //                   ),
            //                   subtitle: Text('this is a subtitle',
            //                       style: _textStyle(color: AppColors.grayColor)),
            //                   trailing: Text(
            //                     'NGN 500.00 / Monthly',
            //                     style: _textStyle(
            //                       fontsize: 12,
            //                     ),
            //                   ),
            //                 ),
            //               );
            //             }),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  generateReceipt(String todo) async {
    double pixelRatio = MediaQuery.of(context).devicePixelRatio;

    final uint8List = await screenshotController.capture(pixelRatio: pixelRatio);

    String tempPath = (await getTemporaryDirectory()).path;
    String fileName = "myFile";

    File file = await File('$tempPath/$fileName.png').create();
    file.writeAsBytesSync(uint8List!);

    todo == 'open' ? openImage(file) : shareReceipt(file);

    Map<Permission, PermissionStatus> statuses = await [
      Permission.photos,
      Permission.storage,
    ].request();

    if (await Permission.storage.request().isGranted) {
      await SaverGallery.saveImage(
        uint8List,
        quality: 100,
        fileName: '$fileName.png',
        androidRelativePath: file.path,
        skipIfExists: false,
      );
      /*  File file = await File('$tempPath/$fileName.png').create();
      file.writeAsBytesSync(uint8List!);
      print('i dey here4');
      await GallerySaver.saveImage(
        file.path,
      );
      print('i dey here5');
      todo == 'open' ? openImage(file) : shareReceipt(file); */
    } else {
      await Permission.storage.request();
    }
  }

  void openImage(File file) {
    OpenFilex.open(file.path);
  }

  shareReceipt(File file) async {
    await Share.shareXFiles([XFile(file.path)]);
  }

  void showFilterBtmsheet() {
    ScreenUtil.init(context);
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        builder: (builder) {
          return IntrinsicHeight(
              child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                const SizedBox(
                  height: 15,
                ),
                BtnElevated(
                    child: const Text('Preview'),
                    onPressed: () async {
                      await generateReceipt('open');
                    }),
                const SizedBox(
                  height: 15,
                ),
                BtnElevated(
                    child: const Text('Share'),
                    onPressed: () async {
                      await generateReceipt('share');
                      Navigator.pop(context);
                    }),
                const SizedBox(
                  height: 15,
                ),
                BtnElevated(
                    child: const Text('Export to CSV'),
                    onPressed: () async {
                      List<List<dynamic>> data = [
                        ['Status', widget.model.status!],
                        ['Payment Link Name', widget.model.paymentLinkName!],
                        [
                          'Date Created',
                          getStrDate(DateTime.parse(widget.model.createdDate!), pattern: "yMMMMEEEEd") ?? ''
                        ],
                        ['Payment Link Type', getPaymentLinkType(widget.model.intervalType ?? 'One-time payment Link')],
                        ['Payment Link ID', widget.model.paymentLinkId!],
                        ['Payment Link', widget.model.customerPaymentLink!],
                      ];
                      widget.exportToCsv(data, widget.model.paymentLinkId ?? "paymentLink_details");
                      Navigator.pop(context);
                    }),
                const SizedBox(
                  height: 15,
                ),
              ],
            ),
          ));
        });
  }

  Widget transactionDetails() {
  return Container(
    padding: EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: getAppColor(Colors.white),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          spreadRadius: 1,
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      children: [
        detailsTile(title: 'Status', value: widget.model.status ?? 'N/A'),
        Divider(),
        detailsTile(title: 'Payment Link Name', value: widget.model.paymentLinkName ?? 'N/A'),
        Divider(),
        detailsTile(
          title: 'Date Created',
          value: widget.model.createdDate != null
              ? getStrDate(DateTime.parse(widget.model.createdDate!), pattern: "yMMMMEEEEd") ?? ''
              : 'N/A',
        ),
        Divider(),
        detailsTile(
            title: 'Payment Link Type',
            value: getPaymentLinkType(widget.model.intervalType ?? 'One-time payment Link')),
        Divider(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Payment Link ID',
              style: TextStyle(
                  fontSize: Get.textScaleFactor * 14,
                  color: getAppColor(Colors.black),
                  fontWeight: FontWeight.w600),
            ),
            detailsTile(title: '', value: widget.model.paymentLinkId ?? 'N/A'),
            if (widget.model.paymentLinkId != null)
              GestureDetector(
                onTap: () {
                  Clipboard.setData(
                    ClipboardData(text: widget.model.paymentLinkId!),
                  ).then(
                      (value) => showSnackBar(content: 'Payment Link Id copied successfully!', title: 'Successful'));
                },
                child: Icon(
                  Icons.copy,
                  size: 16,
                  color: kPrimaryColor,
                ),
              ),
          ],
        ),
        Divider(),
        Column(
          children: [
            Text(
              'Payment Link',
              style: TextStyle(
                  fontSize: Get.textScaleFactor * 14,
                  color: getAppColor(Colors.black),
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
           Column(
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    GestureDetector(
      onTap: widget.model.customerPaymentLink != null
          ? () => WayaSnackBar.launchURL(Get.context!, widget.model.customerPaymentLink!)
          : null,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SelectableText(
          widget.model.customerPaymentLink ?? 'No link available',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontSize: Get.textScaleFactor * 12,
            color: widget.model.customerPaymentLink != null ? Colors.blueAccent : Colors.grey,
          ),
        ),
      ),
    ),
    const SizedBox(height: 5),
    if (widget.model.customerPaymentLink != null)
      GestureDetector(
        onTap: () {
          Clipboard.setData(
            ClipboardData(text: widget.model.customerPaymentLink!),
          ).then((value) => showSnackBar(
              content: 'Payment Link copied successfully!', title: 'Successful'));
        },
        child: Icon(
          Icons.copy,
          size: 20,
          color: kPrimaryColor,
        ),
      ),
  ],
),

             ],
        ),
      ],
    ),
  );
}

  Widget detailsTile({required String title, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                fontSize: Get.textScaleFactor * 14, color: getAppColor(Colors.black), fontWeight: FontWeight.w600),
          ),
          Text(
            value,
            style: TextStyle(fontSize: Get.textScaleFactor * 10),
          ),
        ],
      ),
    );
  }
}

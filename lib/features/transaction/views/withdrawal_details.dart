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
import 'package:wayaquick/features/transaction/model/withdrawal_model.dart';

import '../../../core/widgets/elevated_btn.dart';
import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class WithdrawalDetailsPage extends StatefulWidget {
  const WithdrawalDetailsPage({Key? key, required this.model}) : super(key: key);

  final WithdrawalModel model;

  @override
  State<WithdrawalDetailsPage> createState() => _WithdrawalDetailsPageState();
}

class _WithdrawalDetailsPageState extends State<WithdrawalDetailsPage> {
  ScreenshotController screenshotController = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Withdrawal Details'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
        // actions: [
        //   IconButton(
        //       onPressed: () {
        //         showFilterBtmsheet();
        //       },
        //       icon: Icon(Icons.download, color: getAppColor(Colors.white)))
        // ],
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
                    'NGN ${widget.model.amount!}',
                    style: Get.theme.textTheme.headlineMedium
                        ?.copyWith(fontSize: Get.textScaleFactor * 18, color: getAppColor(Colors.black)),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Text(widget.model.status!),
                    decoration: BoxDecoration(
                      color: getSettlementColor(widget.model.status!),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    'Transaction Receipt',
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
            withdrawalDetails(),
            SizedBox(
              height: 15,
            ),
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
    /*  await GallerySaver.saveImage(
        file.path,
      ); */
    todo == 'open' ? openImage(file) : shareReceipt(file);
    if (await Permission.storage.request().isGranted) {
      await SaverGallery.saveImage(
        uint8List,
        quality: 100,
        fileName: '$fileName.png',
        androidRelativePath: file.path,
        skipIfExists: false,
      );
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
              ],
            ),
          ));
        });
  }

  Widget withdrawalDetails() {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: getAppColor(Colors.white),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        children: [
          detailsTile(
            title: 'Paid On',
            value: getStrDate(DateTime.parse(widget.model.createdDate!), pattern: "yMMMMEEEEd") ?? '',
          ),
          Divider(),
          detailsTile(title: 'Amount', value: widget.model.amount!),
          Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Reference ID',
                style: TextStyle(
                    fontSize: Get.textScaleFactor * 14, color: getAppColor(Colors.black), fontWeight: FontWeight.w600),
              ),
              detailsTile(title: '', value: widget.model.refNo!),
              GestureDetector(
                onTap: () {
                  Clipboard.setData(
                    ClipboardData(text: widget.model.refNo!),
                  ).then((value) => showSnackBar(content: 'Reference ID copied successfully!', title: 'Successful'));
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
          detailsTile(
              title: 'Transaction Type',
              value: widget.model.paymentType == null ? "No type" : widget.model.paymentType!),
          Divider(),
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

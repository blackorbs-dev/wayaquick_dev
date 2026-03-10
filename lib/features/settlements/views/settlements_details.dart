// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:saver_gallery/saver_gallery.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/settlements/model/settlement_model.dart';

import '../../../constants/dark_mode_helper.dart';

class SettlementsDetails extends StatefulWidget {
  const SettlementsDetails({Key? key, required this.model}) : super(key: key);

  final SettlementModel model;

  @override
  State<SettlementsDetails> createState() => _SettlementsDetailsState();
}

class _SettlementsDetailsState extends State<SettlementsDetails> {
  ScreenshotController screenshotController = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Settlement Details'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
        actions: [
          IconButton(
              onPressed: () {
                showFilterBtmsheet();
              },
              icon: Icon(Icons.share, color: getAppColor(Colors.white)))
        ],
      ),
      backgroundColor: getAppColor(Colors.white),
      body: Screenshot(
        controller: screenshotController,
        child: Container(
          child: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    const Align(
                      alignment: Alignment.center,
                      child: CustomSvg(
                        assetName: wayaQuickLogo,
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        'Settlement Receipt',
                        style:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
                      ),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    receiptDetails()
                  ],
                ),
              ),
              const Divider(
                thickness: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget settlementDetails({required String title, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget receiptDetails() {
    return Column(
      children: [
        receiptDetailTile(
            title: 'Settlement Status:',
            value: widget.model.settlementStatus!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600, color: Colors.green)),
        receiptDetailTile(
          title: 'Settled on:',
          value: getStrDate(DateTime.parse(widget.model.settledDate!), pattern: "yMMMMEEEEd") ?? '',
        ),
        receiptDetailTile(
          title: 'Paid On:',
          value: getStrDate(DateTime.parse(widget.model.dateCreated!), pattern: "yMMMMEEEEd") ?? '',
        ),
        receiptDetailTile(title: 'Reference Id:', value: widget.model.settlementReferenceId!),
        receiptDetailTile(title: 'Actual Amount:', value: 'NGN ${widget.model.settlementGrossAmount!.toString()}'),
        receiptDetailTile(title: 'Wayapay Fee', value: 'NGN ${widget.model.wayapayFees!.toString()}'),
        receiptDetailTile(title: 'Settlement Beneficiary Account:', value: widget.model.settlementBeneficiaryAccount!),
        receiptDetailTile(title: 'Settled Amount:', value: 'NGN ${widget.model.settlementNetAmount!.toString()}'),
      ],
    );
  }

  Widget receiptDetailTile({required String title, required String value, TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(fontWeight: FontWeight.w600, fontSize: 16, color: getAppColor(Colors.black)),
          ),
          SizedBox(
            width: 10.w,
          ),
          Expanded(
              child: Text(
            value,
            style: style ?? Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400, fontSize: 12),
            textAlign: TextAlign.justify,
          )),
        ],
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
}

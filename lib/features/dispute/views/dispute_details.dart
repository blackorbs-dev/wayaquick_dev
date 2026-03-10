import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/features/dispute/model/dispute_model.dart';
import '../../../constants/dark_mode_helper.dart';
import '../model/dispute_files.dart';

class DisputeDetails extends StatefulWidget {
  const DisputeDetails({Key? key, required this.model}) : super(key: key);

  final DisputeModel model;

  @override
  State<DisputeDetails> createState() => _DisputeDetailsState();
}

class _DisputeDetailsState extends State<DisputeDetails> with TickerProviderStateMixin {
  var selectedTab = '0'.obs;

  ScreenshotController screenshotController = ScreenshotController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
 List<DisputeFiles> files = [];

if (widget.model.files != null && widget.model.files!.isNotEmpty) {
  try {
    // If files is a direct URL string
    if (widget.model.files!.startsWith("http")) {
      files.add(DisputeFiles(fileUrl: widget.model.files));
    } else {
      // If files is JSON array
      final decoded = jsonDecode(widget.model.files!);
      files = DisputeFiles.fromJsonList(decoded);
    }
  } catch (e) {
    files = [];
  }
}


    TabController tabController = TabController(length: 2, vsync: this);
    ScreenUtil.init(context);

    return Scaffold(
      appBar: AppBar(
        foregroundColor: getAppColor(Colors.white),
        title: Text(
          'Dispute',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: getAppColor(Colors.white)),
        ),
        centerTitle: true,
        backgroundColor: getAppColor(AppColors.primary),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dispute Ticket I.D: ${widget.model.merchantComplaintId ?? "N/A"}'),
            const SizedBox(height: 20),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              elevation: 0,
              child: Container(
                width: double.maxFinite,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Status',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff777777),
                                  fontSize: 15,
                                )),
                           Text(disputeResponse(widget.model.disputeStatus ?? "N/A"),
    style: const TextStyle(
      fontWeight: FontWeight.w900,
      fontSize: 12,
    )),

                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text('Transaction',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff777777),
                                  fontSize: 15,
                                )),
                            Text('₦${widget.model.transactionAmount?.toStringAsFixed(0) ?? "0"}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                )),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Merchant Name',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Color(0xff777777),
              fontSize: 15,
            )),
        Text(widget.model.merchantName ?? "N/A",
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 12,
            )),
      ],
    ),
    Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const Text('Merchant Email',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Color(0xff777777),
              fontSize: 15,
            )),
        Text(widget.model.merchantEmail ?? "N/A",
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 12,
            )),
      ],
    ),
  ],
),
 const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Created At',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff777777),
                                  fontSize: 15,
                                )),
                            Text(widget.model.dateCreated ?? "N/A",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                )),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // const Text('Reference ID',
                            //     style: TextStyle(
                            //       fontWeight: FontWeight.w500,
                            //       color: Color(0xff777777),
                            //       fontSize: 15,
                            //     )),
                            // Text(widget.model.trackingNumber ?? "N/A",
                            //     style: const TextStyle(
                            //       fontWeight: FontWeight.w900,
                            //       fontSize: 12,
                            //     )),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Dispute Type',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff777777),
                                  fontSize: 15,
                                )),
                            Text(widget.model.disputeType ?? "N/A",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                )),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text('Transaction Charge',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff777777),
                                  fontSize: 15,
                                )),
                            Text('₦${widget.model.transactionCharge?.toStringAsFixed(0) ?? "0"}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                )),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Detail Reason for dispute',
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff777777),
                                  fontSize: 15,
                                )),
                            Text(widget.model.reasonForDisputeInDetails ?? "N/A",
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                )),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (files.isNotEmpty)
              Text('Attached Files',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: getAppColor(AppColors.primary),
                    fontSize: 15,
                  )),
            const SizedBox(height: 10),
           if (files.isNotEmpty)
  SizedBox(
    height: Get.height * 0.2,
    child: ListView.builder(
      itemCount: files.length,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final fileUrl = files[index].fileUrl;
        if (fileUrl == null || fileUrl.isEmpty) return const SizedBox();
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Container(
            decoration: BoxDecoration(
                color: const Color(0xffEFEFEF),
                borderRadius: BorderRadius.circular(20)),
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: Get.width * 0.3,
              child: Image.network(
                fileUrl,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.broken_image);
                },
              ),
            ),
          ),
        );
      },
    ),
  ),

             
               ],
        ),
      ),
    );
  }
}

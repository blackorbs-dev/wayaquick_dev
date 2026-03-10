import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc2/views/tier4/ref_upload.dart';
import 'package:wayaquick/features/kyc2/views/tier4/tier4_doc_upload.dart';

class Tier4Kyc extends StatefulWidget {
  const Tier4Kyc({super.key});

  @override
  State<Tier4Kyc> createState() => _Tier4KycState();
}

class _Tier4KycState extends State<Tier4Kyc> {
  final _kycontroller = Get.find<KYCController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Tier Level 4'),
        foregroundColor: Colors.white,
        elevation: 1,
        backgroundColor: primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ListView(
          children: [
            SizedBox(
              height: 25.h,
            ),
            const Align(
              alignment: Alignment.center,
              child: Text(
                'Click on each document to upload',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(
              height: 25.h,
            ),
            documentKyc(
                text: 'Business CAC',
                status: uploadedDocumentStatus('CAC') == 'APPROVED' ? true : false,
                statusString: uploadedDocumentStatus('CAC'),
                onpressed: () {
                  final value =
                      _kycontroller.userKycModel!.tier4.where((element) => element.requirementType == 'CAC').first;
                  Get.to(() => DocumentsUploadT4(
                        reqquiredDocuments: const ['CAC'],
                        id: value.id.toString(),
                      ));
                }),
            documentKyc(
                text: 'Tax Identification Number',
                status: uploadedDocumentStatus('TIN') == 'APPROVED' ? true : false,
                statusString: uploadedDocumentStatus('TIN'),
                onpressed: () {
                  final value =
                      _kycontroller.userKycModel!.tier4.where((element) => element.requirementType == 'TIN').first;
                  Get.to(() => DocumentsUploadT4(
                        reqquiredDocuments: const ['TIN'],
                        id: value.id.toString(),
                      ));
                }),
            documentKyc(
                text: 'Account statement / Reference',
                status: uploadedDocumentStatus('REFERENCE') == 'APPROVED' ? true : false,
                statusString: uploadedDocumentStatus('REFERENCE'),
                onpressed: () {
                  final value = _kycontroller.userKycModel!.tier4
                      .where((element) => element.requirementType == 'REFERENCE')
                      .first;
                  Get.to(() => RefUpload(
                        id: value.id.toString(),
                      ));
                }),
          ],
        ),
      ),
    );
  }

  String uploadedDocumentStatus(String documentType) {
    if (_kycontroller.userKycModel == null) {
      return 'Not available';
    } else {
      final value = _kycontroller.userKycModel!.tier4.where((element) => element.requirementType == documentType).first;
      return value.status;
    }
  }

  Widget documentKyc({
    required String text,
    required bool status,
    required String statusString,
    required Function onpressed,
  }) {
    return GestureDetector(
      onTap: () {
        if (!status) {
          onpressed();
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(width: 1.5, color: Colors.grey.withOpacity(0.3))),
        child: Row(
          children: [
            Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(width: 0.5, color: Colors.grey)),
            ),
            const SizedBox(
              width: 15,
            ),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    const Text(
                      'Status : ',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      statusString,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  ],
                )
              ],
            )),
            const SizedBox(
              width: 10,
            ),
            status
                ? const Icon(
                    Icons.check_circle_outline,
                    color: Colors.green,
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}

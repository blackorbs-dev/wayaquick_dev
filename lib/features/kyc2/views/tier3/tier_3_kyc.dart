import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc2/views/tier3/ip_vc_nin_upload.dart';
import 'package:wayaquick/features/kyc2/views/tier3/passport_upload.dart';

class Tier3Kyc extends StatefulWidget {
  const Tier3Kyc({super.key});

  @override
  State<Tier3Kyc> createState() => _Tier3KycState();
}

class _Tier3KycState extends State<Tier3Kyc> {
  final _kycontroller = Get.find<KYCController>();
  @override
  Widget build(BuildContext context) {
    print('WE');
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Upgrade KYC Level'),
        foregroundColor: Colors.white,
        elevation: 1,
        backgroundColor: primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Flexible(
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
                      text: 'Passport Photograph',
                      status: uploadedDocumentStatus('PHOTO') == 'APPROVED' ? true : false,
                      statusString: uploadedDocumentStatus('PHOTO'),
                      onpressed: () {
                        final value = _kycontroller.userKycModel!.tier3
                            .where((element) => element.requirementType == 'PHOTO')
                            .first;
                        Get.to(() => PassportUpload(
                              documentType: 'PHOTO',
                              documentName: 'Passport Photograph',
                              id: value.id.toString(),
                            ));
                      }),
                  documentKyc(
                      text: 'International Passport/ Voters card/ NIN',
                      status: uploadedDocumentStatus('ID') == 'APPROVED' ? true : false,
                      statusString: uploadedDocumentStatus('ID'),
                      onpressed: () {
                        final value =
                            _kycontroller.userKycModel!.tier3.where((element) => element.requirementType == 'ID').first;
                        Get.to(() => DocumentsUpload(id: value.id.toString()));
                      }),
                  documentKyc(
                      text: 'Utility bill',
                      status: uploadedDocumentStatus('UTILITY') == 'APPROVED' ? true : false,
                      statusString: uploadedDocumentStatus('UTILITY'),
                      onpressed: () {
                        final value = _kycontroller.userKycModel!.tier3
                            .where((element) => element.requirementType == 'UTILITY')
                            .first;
                        Get.to(() => PassportUpload(
                              id: value.id.toString(),
                              documentType: 'UTILITY',
                              documentName: 'Utility Bill',
                            ));
                      }),
                ],
              ),
            ),
            // const SupportWidget(),
            const SizedBox(
              height: 30,
            ),
          ],
        ),
      ),
    );
  }

  String uploadedDocumentStatus(String documentType) {
    if (_kycontroller.userKycModel == null) {
      return 'Not available';
    } else {
      final value = _kycontroller.userKycModel!.tier3.where((element) => element.requirementType == documentType).first;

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

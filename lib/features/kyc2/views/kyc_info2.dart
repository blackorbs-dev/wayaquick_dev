// ignore_for_file: prefer_const_literals_to_create_immutables

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/functions.dart';
import 'package:wayaquick/features/kyc2/views/share_holder_detail.dart';

import '../../auth/controller/auth_controller.dart';
import '../controller/kyc_controller.dart';
import '../model/all_cac_document.dart' as alldoc;
import '../model/director_shareholder.dart';
import 'director_detail.dart';

class KycInfo2New extends StatefulWidget {
  const KycInfo2New({
    super.key,
    required this.isVerified,
    this.model,
    required this.model2,
  });

  final bool isVerified;
  final DirectorAndShareHolders? model;
  final List<alldoc.AllCaCdocuments> model2;

  @override
  State<KycInfo2New> createState() => _KycInfo2NewState();
}

class _KycInfo2NewState extends State<KycInfo2New> {
  final _authController = Get.find<WayaQuickAuthController>();
  final _kycontroller = Get.find<KYCController>();

  Director? director1;
  Director? director2;
  Director? shareHolder1;
  Director? shareHolder2;
  List<alldoc.AllCaCdocuments> director1Documents = [];
  List<alldoc.AllCaCdocuments> director2Documents = [];
  List<alldoc.AllCaCdocuments> shareHolder1Documents = [];
  List<alldoc.AllCaCdocuments> shareHolder2Documents = [];

  init() {
    try {
      if (widget.model != null) {
        if (widget.model!.directors != null && widget.model!.directors!.isNotEmpty) {
          director1Documents =
              widget.model2.where((element) => element.director?.id == widget.model!.directors![0].id).toList();
          print('director 1 documents is ${director1Documents.length}');
          Director? result = widget.model!.directors![0];
          director1 = result;
          if (widget.model!.directors!.length > 1) {
            Director? result2 = widget.model!.directors![1];

            director2 = result2;
            director2Documents =
                widget.model2.where((element) => element.director?.id == widget.model!.directors![1].id).toList();
          }
        }

        if (widget.model!.shareHolders != null && widget.model!.shareHolders!.isNotEmpty) {
          var result = widget.model!.shareHolders![0];

          shareHolder1 = result;
          shareHolder1Documents =
              widget.model2.where((element) => element.shareHolder?.id == widget.model!.shareHolders![0].id).toList();

          if (widget.model!.shareHolders!.length > 1) {
            var result2 = widget.model!.shareHolders![1];

            shareHolder2 = result2;
            shareHolder2Documents =
                widget.model2.where((element) => element.shareHolder?.id == widget.model!.shareHolders![1].id).toList();
          }
        }
      }
    } catch (e) {
      print('there is an error');
      print(e);
    }
  }

  @override
  void initState() {
    init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    init();
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _kycontroller.isBvnLoading.value,
        child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: const Text('Upgrade KYC Level'),
              foregroundColor: Colors.white,
              elevation: 1,
              backgroundColor: primaryColor,
            ),
            body: Padding(
              padding: const EdgeInsets.all(15),
              child: ListView(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text('Status:'),
                      const SizedBox(
                        width: 5,
                      ),
                      Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: widget.isVerified ? Colors.green : Colors.red),
                        height: 30.h,
                        width: 150.w,
                        child: Text(
                          widget.isVerified ? 'Completed' : 'Not Completed',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  staffTile(
                      reason: director1?.status == 'REJECTED' ? director1!.reason! : null,
                      title: director1 != null ? 'Director 1 Details -  (${director1?.status})' : 'Director 1 Details',
                      // reason: director1!.status == 'REJECTED'?,
                      value: director1 != null ? '${director1!.firstName!} ${director1!.lastName!}' : null,
                      status: director1?.status == 'APPROVED',
                      onpressed: () {
                        // print(director1Documents);
                        Get.to(() => DirectorDetailScreen(
                              model2: director1Documents,
                              couunt: '1',
                              model: director1,
                            ));
                      }),
                  staffTile(
                      reason: director2?.status == 'REJECTED' ? director2!.reason! : null,
                      title: director2 != null ? 'Director 2 Details -  (${director2?.status})' : 'Director 2 Details',
                      value: director2 != null ? '${director2!.firstName!} ${director2!.lastName!}' : null,
                      status: director2?.status == 'APPROVED',
                      onpressed: () {
                        Get.to(() => DirectorDetailScreen(
                              model2: director2Documents,
                              model: director2,
                              couunt: '2',
                            ));
                      }),
                  staffTile(
                      reason: shareHolder1?.status == 'REJECTED' ? shareHolder1!.reason! : null,
                      title: shareHolder1 != null
                          ? 'Shareholder 1 Details -  (${shareHolder1?.status})'
                          : 'Shareholder 1 Details',
                      value: shareHolder1 != null ? '${shareHolder1!.firstName!} ${shareHolder1!.lastName!}' : null,
                      status: shareHolder1?.status == 'APPROVED',
                      onpressed: () {
                        Get.to(() => ShareHolderDetails(
                              model2: shareHolder1Documents,
                              model: shareHolder1,
                              couunt: '1',
                            ));
                      }),
                  staffTile(
                      reason: shareHolder2?.status == 'REJECTED' ? shareHolder2!.reason! : null,
                      title: shareHolder2 != null
                          ? 'Shareholder 1 Details -  (${shareHolder2?.status})'
                          : 'Shareholder 2 Details',
                      value: shareHolder2 != null ? '${shareHolder2!.firstName!} ${shareHolder2!.lastName!}' : null,
                      status: shareHolder2?.status == 'APPROVED',
                      onpressed: () {
                        Get.to(() => ShareHolderDetails(
                              model2: shareHolder2Documents,
                              model: shareHolder2,
                              couunt: '2',
                            ));
                      }),
                  SizedBox(
                    height: 20.h,
                  ),
                  _kycontroller.tier3 != null
                      ? Align(
                          alignment: Alignment.centerLeft,
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            const Text(
                              'You are limited to',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Text(
                                'Daily transaction limit count  - ${_kycontroller.tier3!.kycTier!.dailyTransactionLimitCount!} ',
                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Text(
                                'Daily transaction limit - NGN ${formatCurrency(_kycontroller.tier3!.kycTier!.dailyTransactionLimit)}',
                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                              child: Text(
                                'Single Transaction Limit - NGN ${formatCurrency(_kycontroller.tier3!.transactionLimit.toString())} ',
                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                              ),
                            ),
                          ]),
                        )
                      : const SizedBox.shrink()
                ],
              ),
            )),
      ),
    );
  }

  Widget staffTile({
    required String title,
    String? value,
    String? reason,
    required bool status,
    required Function onpressed,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(
          height: 5,
        ),
        reason == null
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  reason,
                  style: const TextStyle(fontWeight: FontWeight.w400),
                ),
              ),
        GestureDetector(
          onTap: () {
            onpressed();
            // if (value == null) {
            //   onpressed();
            // }
          },
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(width: 1, color: Colors.grey)),
                  height: 50,
                  child: Row(
                    children: [
                      Expanded(child: Text(value ?? 'Click to enter details')),
                      const SizedBox(
                        width: 10,
                      ),
                      const Icon(
                        Icons.arrow_forward,
                        color: Colors.green,
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Icon(
                !status ? Icons.info_outline_rounded : Icons.check_circle_outline,
                color: value != 'APPROVED' ? primaryColor : Colors.green,
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _manageTile(
      {required String title, required String subtitle, bool isVerified = false, required Function onpressed}) {
    return GestureDetector(
      onTap: () {
        if (!isVerified) {
          onpressed();
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5.0),
        child: Card(
          color: Colors.white,
          child: ListTile(
            title: Text(
              title,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Text(
                subtitle,
                style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14, color: Colors.black),
              ),
            ),
            trailing: isVerified
                ? const Icon(
                    Icons.check_circle_outline,
                    color: Colors.green,
                  )
                : const Icon(Icons.arrow_forward_ios),
          ),
        ),
      ),
    );
  }
}

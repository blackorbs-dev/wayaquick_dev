import 'dart:io';

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
// import 'package:wayaquick/core/helpers/functions.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/core/widgets/elevated_btn.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';

import '../../../../core/helpers/utils.dart';

class PassportUpload extends StatefulWidget {
  const PassportUpload({super.key, required this.documentType, required this.documentName, required this.id});
  final String documentType;
  final String documentName;
  final String id;

  @override
  State<PassportUpload> createState() => _PassportUploadState();
}

class _PassportUploadState extends State<PassportUpload> {
  final kycController = Get.find<KYCController>();
  @override
  Widget build(BuildContext context) {
    print(widget.id);
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: kycController.isLoading.value,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: const Text('Tier level 3'),
            foregroundColor: Colors.white,
            elevation: 1,
            backgroundColor: primaryColor,
          ),
          body: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Select and upload your ${widget.documentName}'),
                const SizedBox(
                  height: 20,
                ),
                Flexible(
                  child: Column(
                    children: [
                      Container(
                        height: 300,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          border: Border.all(color: primaryColor, width: 2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: images.isEmpty
                            ? GestureDetector(
                                onTap: () {
                                  selectImages();
                                },
                                child: const Center(
                                    child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.attach_file),
                                    Text('Click here to upload'),
                                  ],
                                )),
                              )
                            : Image.file(
                                images[0],
                                fit: BoxFit.contain,
                              ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      images.isNotEmpty
                          ? GestureDetector(
                              onTap: () {
                                setState(() {
                                  images = [];
                                });
                              },
                              // /kyc-service/api/v1/kyc/upload/documents/{userId}
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.delete,
                                    color: primaryColor,
                                  ),
                                  const Text('Delete file'),
                                ],
                              ),
                            )
                          : const SizedBox.shrink(),
                    ],
                  ),
                ),
                BtnElevated(
                    child: const Text('Upload'),
                    onPressed: () {
                      if (images.isNotEmpty) {
                        kycController.uploadImage1(images[0],
                            id: widget.id,
                            onsuccess: updateSuccesful,
                            documentType: widget.documentType,
                            documentNumber: getRandomString(8));
                      } else {
                        showSnackBar(content: 'select a photo to upload');
                      }
                    }),
                //  const SupportWidget(),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void updateSuccesful() {
    setState(() {
      images = [];
    });

    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              backgroundColor: Colors.white,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
              content: Builder(
                builder: (context) {
                  // Get available height and width of the build area of this widget. Make a choice depending on the size.
                  var height = MediaQuery.of(context).size.height;
                  var width = MediaQuery.of(context).size.width;

                  return Container(
                      color: Colors.white,
                      height: height * 0.15,
                      width: width * 0.5,
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomSvg(
                            assetName: success,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Profile Updated Successfully',
                            style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
                          )
                        ],
                      ));
                },
              ),
            ));
  }

  List<File> images = [];

  void selectImages() async {
    var res = await pickImages(allowMultiple: false);
    setState(() {
      images = res;
    });
    print(images[0].path);
  }
}

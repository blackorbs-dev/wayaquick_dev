import 'dart:io';

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/core/widgets/custom_dropdown.dart';
import 'package:wayaquick/core/widgets/elevated_btn.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';

class DocumentsUploadT4 extends StatefulWidget {
  const DocumentsUploadT4({super.key, required this.id, required this.reqquiredDocuments});
  final String id;
  final List<String> reqquiredDocuments;

  @override
  State<DocumentsUploadT4> createState() => _DocumentsUploadT4State();
}

class _DocumentsUploadT4State extends State<DocumentsUploadT4> {
  String? selectedDisputeType;

  final TextEditingController _documentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  List<String> disputeType = [];

  @override
  void initState() {
    disputeType = widget.reqquiredDocuments;
    super.initState();
  }

  final kycController = Get.find<KYCController>();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: kycController.isLoading.value,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: const Text('Upload KYC document'),
            foregroundColor: Colors.white,
            elevation: 1,
            backgroundColor: primaryColor,
          ),
          body: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    child: Column(
                      children: [
                        Form(
                          key: _formKey,
                          child: Flexible(
                            child: ListView(
                              children: [
                                CustomDropDownWidget(
                                  value: disputeType[0],
                                  withBorder: true,
                                  labelText: 'Select document',
                                  lableStyle: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  hintText: 'Select document to upload',
                                  items: disputeType
                                      .map((item) => DropdownMenuItem<String>(
                                            value: item,
                                            child: Text(
                                              item,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ))
                                      .toList(),
                                  onChanged: (value) {
                                    selectedDisputeType = value;
                                    setState(() {
                                      //
                                    });
                                    // if (value == 'Payments') {
                                    //   setState(() {
                                    //     //
                                    //   });
                                    // }
                                  },
                                  onSaved: (value) {},
                                  validator: (value) {
                                    if (value == null) {
                                      return 'Please select document type.';
                                    } else {
                                      return null;
                                    }
                                  },
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                if (disputeType[0] == 'CAC' || disputeType[0] == 'TIN') tinOrCAC(),
                                Column(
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
                              ],
                            ),
                          ),
                        ),
                        BtnElevated(
                            child: const Text('Upload'),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                if (images.isNotEmpty) {
                                  kycController.uploadImage1(images[0],
                                      id: widget.id,
                                      onsuccess: updateSuccesful,
                                      documentType: disputeType[0],
                                      documentNumber: _documentController.text);
                                } else {
                                  showSnackBar(content: 'select a photo to upload');
                                }
                              }
                            }),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget tinOrCAC() {
    return LabelTextFormField(
      labelText: '${disputeType[0]} Number',
      hintText: disputeType[0],
      controller: _documentController,
      labelstyle: const TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w600,
      ),
      validator: (value) {
        if (value != '') {
          return null;
        } else {
          return "${disputeType[0]} number cannot be empty";
        }
      },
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
                            assetName: success2,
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
    // print(images[0].path);
  }
}

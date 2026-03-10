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

class DocumentsUpload extends StatefulWidget {
  const DocumentsUpload({super.key, required this.id});
  final String id;

  @override
  State<DocumentsUpload> createState() => _DocumentsUploadState();
}

class _DocumentsUploadState extends State<DocumentsUpload> {
  String? selectedDocuments;
  final TextEditingController _documentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  List<String> documentsTypes = ['International Passport', "Voter's Card", 'NIN', "Driver's License"];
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
                                  withBorder: true,
                                  labelText: 'Select document',
                                  lableStyle: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  hintText: 'Select document to upload',
                                  items: documentsTypes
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
                                    selectedDocuments = value;
                                    setState(() {
                                      //
                                    });
                                    if (selectedDocuments != null && selectedDocuments == 'NIN') {
                                      showBVNdialog();
                                    }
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
                                if (selectedDocuments != null && selectedDocuments == 'International Passport')
                                  internationalPassport(),
                                if (selectedDocuments != null && selectedDocuments == "Voter's Card") votersCard(),
                                if (selectedDocuments != null && selectedDocuments == 'NIN') nin(),
                                if (selectedDocuments != null && selectedDocuments == "Driver's License")
                                  driversLicense(),
                                if (selectedDocuments != null && selectedDocuments == 'NIN') getNiN(),
                                Column(
                                  children: [
                                    Container(
                                      height: 200,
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
                                  var value = documentType(selectedDocuments!);
                                  print(value);
                                  kycController.uploadImage1(images[0],
                                      id: widget.id,
                                      onsuccess: updateSuccesful,
                                      documentType: documentType(selectedDocuments!) ?? '',
                                      documentNumber: _documentController.text);
                                } else {
                                  showSnackBar(content: 'select a photo to upload');
                                }
                              }
                            }),
                        // const SupportWidget(),
                        const SizedBox(
                          height: 10,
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

  Widget getNiN() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 10,
        ),
        Text('Steps to generate a 16-digit virtual national identification number (VNIN) using the NIMC app:'),
        SizedBox(
          height: 15,
        ),
        Row(
          children: [Text('1.'), Expanded(child: Text('Download the NIMC app'))],
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          children: [Text('2.'), Expanded(child: Text('Follow the steps to generate VNIN on the NIMC app'))],
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          children: [Text('3.'), Expanded(child: Text("Select 'input Enterprise short-code' and enter 951641 "))],
        ),
        SizedBox(
          height: 5,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('4.'),
            Expanded(child: Text('Copy your generated virtual NIN and paste it in the input field above'))
          ],
        ),
        SizedBox(
          height: 15,
        ),
        Text(
          'or dial *346*3*Your NIN Number*951641#',
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        SizedBox(
          height: 15,
        ),
      ],
    );
  }

// [PHOTO,NIN,DRIVER_LICENSE,VOTERS_CARD,INTERNATIONAL_PASSPORT,CAC,ACCOUNT_STATEMENT,TIN,REFERENCE,UTILITY]
  String? documentType(String value) {
    print(value);
    if (value == 'International Passport') {
      return 'INTERNATIONAL_PASSPORT';
    }
    if (value == "Voter's Card") {
      return 'VOTERS_CARD';
    }
    if (value == 'NIN') {
      return 'NIN';
    }
    if (value == "Driver's License") {
      return 'DRIVER_LICENSE';
    }
    return null;
  }

  Widget internationalPassport() {
    return LabelTextFormField(
      labelText: 'Passport Number',
      hintText: 'Passport Number',
      controller: _documentController,
      labelstyle: const TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w600,
      ),
      validator: (value) {
        if (value != '') {
          return null;
        } else {
          return "Passport Number cannot be empty";
        }
      },
    );
  }

  Widget votersCard() {
    return LabelTextFormField(
      labelText: 'Voters Card Number',
      hintText: 'voters card number',
      controller: _documentController,
      labelstyle: const TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w600,
      ),
      validator: (value) {
        if (value != '') {
          return null;
        } else {
          return "Voters card number cannot be empty";
        }
      },
    );
  }

  Widget nin() {
    return LabelTextFormField(
      labelText: 'VNIN ',
      hintText: 'Virtual national identification number (VNIN)',
      controller: _documentController,
      labelstyle: const TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w600,
      ),
      validator: (value) {
        if (value != '') {
          return null;
        } else {
          return "NIN Number cannot be empty";
        }
      },
    );
  }

  Widget driversLicense() {
    return LabelTextFormField(
      labelText: "Driver's License",
      hintText: "Driver's License",
      controller: _documentController,
      labelstyle: const TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w600,
      ),
      validator: (value) {
        if (value != '') {
          return null;
        } else {
          return "Field cannot be empty";
        }
      },
    );
  }

  void showBVNdialog() {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              "VNINs are replacing NINs!",
              style: TextStyle(color: primaryColor, fontWeight: FontWeight.w500),
            ),
            content: const Text(
              "The Nigerian government is mandating that companies use a 16-digit virtual national identification number (VNIN) to verify your national identification number (NIN). To successfully verify your NIN on the Wayabank app please carefully follow the steps on this screen.",
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.w400),
            ),
            actions: <Widget>[
              TextButton(
                child: const Text('Close'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        });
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

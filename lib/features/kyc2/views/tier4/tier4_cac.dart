import 'dart:io';

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/image_formfield2.dart';

import '../../controller/kyc_controller.dart';
import '../../model/all_cac_document.dart' as alldoc;

class CACtier4 extends StatefulWidget {
  const CACtier4({super.key, required this.isVerified, required this.model2});
  final List<alldoc.AllCaCdocuments> model2;

  final bool isVerified;

  @override
  State<CACtier4> createState() => _CACtier4State();
}

class _CACtier4State extends State<CACtier4> {
  final kycController = Get.find<KYCController>();
  final cacDocumentController = TextEditingController();
  final cacCertificateController = TextEditingController();
  final directorListController = TextEditingController();
  final mermatController = TextEditingController();
  final tinController = TextEditingController();
  final bankRefernce1Controller = TextEditingController();
  final bankRefernce2Controller = TextEditingController();

  //
  String cacDocumentStatus = 'Pending';
  String cacCertificateStatus = 'Pending';
  String mermatStatus = 'Pending';
  String tinStatus = 'Pending';
  String ref1 = 'Pending';
  String ref2 = 'Pending';

  //

  alldoc.AllCaCdocuments? document;
  alldoc.AllCaCdocuments? certificate;
  alldoc.AllCaCdocuments? mermat;
  alldoc.AllCaCdocuments? tin;
  alldoc.AllCaCdocuments? refdoc1;
  alldoc.AllCaCdocuments? refdoc2;

  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final _formKey3 = GlobalKey<FormState>();
  final _formKey4 = GlobalKey<FormState>();
  final _formKey5 = GlobalKey<FormState>();
  final _formKey6 = GlobalKey<FormState>();

  @override
  void initState() {
    final res1 = widget.model2.where((element) => element.docType == 'CAC_DOCUMENT');
    document = res1.isNotEmpty ? res1.first : null;

    final res2 = widget.model2.where((element) => element.docType == 'CAC_CERTIFICATE');
    certificate = res2.isNotEmpty ? res2.first : null;

    final res = widget.model2.where((element) => element.docType == 'CAC_MEMART');
    mermat = res.isNotEmpty ? res.first : null;

    print(res.length);

    final res3 = widget.model2.where((element) => element.docType == 'TAX_DOCUMENT');
    tin = res3.isNotEmpty ? res3.first : null;

    final ref4 = widget.model2.where((element) => element.docType == 'BANK_REFERENCE_I');
    refdoc1 = ref4.isNotEmpty ? ref4.first : null;

    final ref5 = widget.model2.where((element) => element.docType == 'BANK_REFERENCE_II');

    refdoc2 = ref5.isNotEmpty ? ref5.first : null;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: kycController.isLoading.value,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: true,
            centerTitle: true,
            title: const Text('Tier 4'),
            foregroundColor: Colors.white,
            elevation: 1,
            backgroundColor: primaryColor,
          ),
          body: Padding(
            padding: const EdgeInsets.all(15),
            child: ListView(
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
                documentTile(
                  formKey: _formKey1,
                  status: document?.status ?? cacDocumentStatus,
                  title: 'CAC Document',
                  onChanged: (value) async {
                    if (value != null) {
                      final imageUrl = await kycController.uploadImage(value, fileName: 'cacdocument');
                      if (imageUrl != null) {
                        cacDocumentController.text = imageUrl;
                      }
                    }
                  },
                  validator: (imageFile) {
                    if (imageFile == null) {
                      return 'Please select an image';
                    }
                    if (cacDocumentController.text.isEmpty) {
                      return 'Unable to upload, try again';
                    }

                    return null;
                  },
                  onUploadPressed: () {
                    Map<String, dynamic> data = {
                      "cacDocument": true,
                      "cacDocumentUrl": cacDocumentController.text,
                    };
                    kycController.tier4DocumentUpload(kycController.tier4!.businessRequirementId.toString(), data,
                        onSuccess: () {
                      setState(() {
                        cacDocumentStatus = 'Under Review';
                      });
                      updateSuccesful();
                    });
                  },
                ),
                documentTile(
                  formKey: _formKey2,
                  status: certificate?.status ?? cacCertificateStatus,
                  title: 'CAC Certificate',
                  onChanged: (value) async {
                    if (value != null) {
                      final imageUrl = await kycController.uploadImage(value, fileName: 'cacdocument');
                      if (imageUrl != null) {
                        cacCertificateController.text = imageUrl;
                      }
                    }
                  },
                  validator: (imageFile) {
                    if (imageFile == null) {
                      return 'Please select an image';
                    }
                    if (cacCertificateController.text.isEmpty) {
                      return 'Unable to upload, try again';
                    }

                    return null;
                  },
                  onUploadPressed: () {
                    Map<String, dynamic> data = {
                      "cacCertificate": true,
                      "cacCertificateUrl": cacCertificateController.text,
                    };
                    kycController.tier4DocumentUpload(kycController.tier4!.businessRequirementId.toString(), data,
                        onSuccess: () {
                      setState(() {
                        cacCertificateStatus = 'Under Review';
                      });
                      updateSuccesful();
                    });
                  },
                ),
                documentTile(
                  formKey: _formKey3,
                  status: mermat?.status ?? mermatStatus,
                  title: 'CAC Document - Mermart',
                  onChanged: (value) async {
                    if (value != null) {
                      final imageUrl = await kycController.uploadImage(value, fileName: 'cacdocument');
                      if (imageUrl != null) {
                        mermatController.text = imageUrl;
                      }
                    }
                  },
                  validator: (imageFile) {
                    if (imageFile == null) {
                      return 'Please select an image';
                    }
                    if (mermatController.text.isEmpty) {
                      return 'Unable to upload, try again';
                    }

                    return null;
                  },
                  onUploadPressed: () {
                    Map<String, dynamic> data = {
                      "cacMemart": true,
                      "cacMemartUrl": mermatController.text,
                    };
                    kycController.tier4DocumentUpload(kycController.tier4!.businessRequirementId.toString(), data,
                        onSuccess: () {
                      setState(() {
                        mermatStatus = 'Under Review';
                      });
                      updateSuccesful();
                    });
                  },
                ),
                documentTile(
                  formKey: _formKey4,
                  status: tin?.status ?? tinStatus,
                  title: 'Taxpayer Identification Number (TIN)',
                  onChanged: (value) async {
                    if (value != null) {
                      final imageUrl = await kycController.uploadImage(value, fileName: 'cacdocument');
                      if (imageUrl != null) {
                        tinController.text = imageUrl;
                      }
                    }
                  },
                  validator: (imageFile) {
                    if (imageFile == null) {
                      return 'Please select an image';
                    }
                    if (tinController.text.isEmpty) {
                      return 'Unable to upload, try again';
                    }

                    return null;
                  },
                  onUploadPressed: () {
                    Map<String, dynamic> data = {"taxDocument": true, "taxDocumentUrl": tinController.text};
                    kycController.tier4DocumentUpload(kycController.tier4!.businessRequirementId.toString(), data,
                        onSuccess: () {
                      setState(() {
                        tinStatus = 'Under Review';
                      });
                      updateSuccesful();
                    });
                  },
                ),
                documentTile(
                  formKey: _formKey5,
                  status: refdoc1?.status ?? ref1,
                  title: 'Reference from Bank 1',
                  onChanged: (value) async {
                    if (value != null) {
                      final imageUrl = await kycController.uploadImage(value, fileName: 'cacdocument');
                      if (imageUrl != null) {
                        bankRefernce1Controller.text = imageUrl;
                      }
                    }
                  },
                  validator: (imageFile) {
                    if (imageFile == null) {
                      return 'Please select an image';
                    }
                    if (bankRefernce1Controller.text.isEmpty) {
                      return 'Unable to upload, try again';
                    }

                    return null;
                  },
                  onUploadPressed: () {
                    Map<String, dynamic> data = {
                      "bankReference1": true,
                      "bankReference1Url": bankRefernce1Controller.text,
                    };
                    kycController.tier4DocumentUpload(kycController.tier4!.businessRequirementId.toString(), data,
                        onSuccess: () {
                      setState(() {
                        ref1 = 'Under Review';
                      });
                      updateSuccesful();
                    });
                  },
                ),
                documentTile(
                  formKey: _formKey6,
                  status: refdoc2?.status ?? ref2,
                  title: 'Reference from Bank 2',
                  onChanged: (value) async {
                    if (value != null) {
                      final imageUrl = await kycController.uploadImage(value, fileName: 'cacdocument');
                      if (imageUrl != null) {
                        bankRefernce2Controller.text = imageUrl;
                      }
                    }
                  },
                  validator: (imageFile) {
                    if (imageFile == null) {
                      return 'Please select an image';
                    }
                    if (bankRefernce2Controller.text.isEmpty) {
                      return 'Unable to upload, try again';
                    }

                    return null;
                  },
                  onUploadPressed: () {
                    Map<String, dynamic> data = {
                      "bankReference2": true,
                      "bankReference2Url": bankRefernce2Controller.text,
                    };
                    kycController.tier4DocumentUpload(kycController.tier4!.businessRequirementId.toString(), data,
                        onSuccess: () {
                      setState(() {
                        ref2 = 'Under Review';
                      });
                      updateSuccesful();
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void upl(File? value) async {
    if (value != null) {
      final imageUrl = await kycController.uploadImage(value, fileName: 'cacdocument');
      if (imageUrl != null) {
        mermatController.text = imageUrl;
      }
    }
  }

  void updateSuccesful() {
    // isSucess = true;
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
                            'Document Updated Successfully',
                            style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
                          )
                        ],
                      ));
                },
              ),
            ));
  }
}

Widget documentTile(
    {title,
    bool allowManualUpload = true,
    required GlobalKey<FormState> formKey,
    required String status,
    String? imageUrl,
    required Function onChanged,
    required Function onUploadPressed,
    required String? Function(File?)? validator}) {
  return Form(
    key: formKey,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(title),
            const SizedBox(
              width: 15,
            ),
            !allowManualUpload
                ? const SizedBox.shrink()
                : Expanded(
                    child: Text(
                    'Status - $status',
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                  ))
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
  width: !allowManualUpload ? Get.width * 0.8 : 0.38.sw,
  child: imageUrl != null && imageUrl.isNotEmpty
      ? ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            imageUrl,
            height: 120,
            fit: BoxFit.cover,
          ),
        )
      : ImagePickerFormField2(
          onChanged: (value) => onChanged(value),
          labelText: title,
          validator: validator,
        ),
),

            const SizedBox(
              width: 10,
            ),
            !allowManualUpload
                ? const SizedBox.shrink()
                : Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (formKey.currentState!.validate()) {
                            onUploadPressed();
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          height: 40,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(width: 1, color: Colors.grey)),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.system_update_alt,
                                size: 14,
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Text(
                                'Upload',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                              )
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Icon(
                        status != 'APPROVED' ? Icons.info_outline_rounded : Icons.check_circle_outline,
                        color: status != 'APPROVED' ? primaryColor : Colors.green,
                      )
                    ],
                  ),
          ],
        ),
        const SizedBox(
          height: 15,
        ),
      ],
    ),
  );
}

// ignore_for_file: avoid_print

import 'dart:io';

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wayaquick/core/helpers/colors.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';

class BVNVerification extends StatefulWidget {
  const BVNVerification({super.key});

  @override
  State<BVNVerification> createState() => _BVNVerificationState();
}

class _BVNVerificationState extends State<BVNVerification> {
  final TextEditingController _bvnController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();
  final _kycController = Get.find<KYCController>();

  final _authController = Get.find<WayaQuickAuthController>();
  @override
  Widget build(BuildContext context) {
    return BlurryModalProgressHUD(
      inAsyncCall: false,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text('Add BVN'),
          foregroundColor: Colors.black,
          elevation: 1,
          backgroundColor: AppColors.primary,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(
                    height: 25.h,
                  ),
                  LabelTextFormField(
                    maxLength: 11,
                    helperText: 'Enter your 11 digits BVN Number',
                    keyboardType: TextInputType.number,
                    hintText: 'Input your BVN (11 digits)',
                    noBorder: true,
                    controller: _bvnController,
                    validator: (value) {
                      if (value != '') {
                        return null;
                      } else {
                        return "field cannot be empty";
                      }
                    },
                  ),
                  SizedBox(
                    height: 50.h,
                  ),
                  Flatbutton(
                      text: 'Next',
                      onpressed: () async {
                        if (_formKey.currentState!.validate()) {
                          final value = _kycController.userKycModel!.tier2
                              .where((element) => element.requirementType == 'BVN')
                              .first;

                          File file = await saveToFile(_bvnController.text);
                          _kycController.uploadImage1(file, onsuccess: () {
                            _kycController.sendEmailNotificationToAdminVm(
                                personalisedMessage: "BVN document has been submitted for approval",
                                customerEmail: _authController.profileModel.email ?? '',
                                customerFirstname: _authController.profileModel.firstName ?? '',
                                customerBvn: _bvnController.text,
                                customerLastname: _authController.profileModel.surname ?? '');
                          }, documentType: 'BVN', id: value.id.toString(), documentNumber: _bvnController.text);
                        }
                      }),
                  const SizedBox(
                    height: 30,
                  ),
                  const Text(
                    'Dial *565*0# to get BVN',
                    style: TextStyle(color: AppColors.grayColor, fontWeight: FontWeight.w500, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<File> saveToFile(String text) async {
    try {
      // Get the directory to save the file
      final directory = await getApplicationDocumentsDirectory();

      // Define the file path and name
      final file = File('${directory.path}/bvn.txt');

      // Write the content to the file
      await file.writeAsString(text);

      return file; // Return the file object
    } catch (e) {
      throw Exception('Error saving file: $e');
    }
  }
}

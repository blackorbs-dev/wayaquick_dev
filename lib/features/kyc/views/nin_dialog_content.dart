import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wayaquick/core/Theme/app_style.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/custom_text_field.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';

class NINDialog extends StatefulWidget {
  const NINDialog({
    super.key,
    required TextEditingController ninController,
  }) : _ninController = ninController;

  final TextEditingController _ninController;

  @override
  State<NINDialog> createState() => _NINDialogState();
}

class _NINDialogState extends State<NINDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final _kycController = Get.find<KYCController>();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Enter Your NIN',
                style: AppTextStyles.h4.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextField(
                textController: widget._ninController,
                showTopLabel: true,
                topLabelText: "Input Your NIN",
                validator: (value) {
                  if (value != '') {
                    return null;
                  } else {
                    return "NIN cannot be empty";
                  }
                },
                maxLength: 11,
                counterText: '',
                keyboardType: TextInputType.number,
              ),
              Flatbutton(
                  text: 'Submit',
                  onpressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final value =
                          _kycController.userKycModel!.tier3.where((element) => element.requirementType == 'ID').first;
                      File file = await saveToFile(widget._ninController.text);
                      _kycController.uploadImage1(file,
                          onsuccess: onSuccess,
                          documentType: 'NIN',
                          documentNumber: widget._ninController.text,
                          id: value.id.toString());
                    }
                  })
            ],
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
      final file = File('${directory.path}/nin.txt');

      // Write the content to the file
      await file.writeAsString(text);

      return file; // Return the file object
    } catch (e) {
      throw Exception('Error saving file: $e');
    }
  }

  onSuccess(context) {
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
                            assetName: "assets/svgs/success.svg",
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'NIN submitted Successfully',
                            style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.w500),
                          )
                        ],
                      ));
                },
              ),
            ));
  }
}

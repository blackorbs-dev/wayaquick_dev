import 'dart:io';

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:wayaquick/features/dispute/controller/dispute_controller.dart';
import 'package:wayaquick/features/dispute/views/dispute.dart';

import '../../../core/Theme/app_color.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/textform_field.dart';
import '../../../constants/constants.dart';
import '../../../constants/dark_mode_helper.dart';

class CreateDisputeScreen extends StatefulWidget {
  const CreateDisputeScreen({Key? key}) : super(key: key);

  @override
  State<CreateDisputeScreen> createState() => _CreateDisputeScreenState();
}

class _CreateDisputeScreenState extends State<CreateDisputeScreen> {
  final _formKey = GlobalKey<FormState>();

  final DisputeController _disputeController =
      Get.put(DisputeController());

  String? disputeCategory;
  File? attachment;

  final TextEditingController descriptionController =
      TextEditingController();
  final TextEditingController disputeAmountController =
      TextEditingController();
  final TextEditingController transactionChargeController =
      TextEditingController();
  final TextEditingController transactionDateController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _disputeController.isLoading.value,
        child: Scaffold(
          backgroundColor: getAppColor(AppColors.background),
          appBar: AppBar(
            backgroundColor: getAppColor(AppColors.primary),
            title: const Text('Create New Dispute'),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  const Text(
                    'Please enter information to raise a dispute\n'
                    'Fields marked with an asterisk (*) are required.',
                  ),
                  const SizedBox(height: 20),

                  /// Dispute Category
                  _label('Dispute Category*'),
                  DropdownButtonFormField2(
                    decoration: _inputDecoration(),
                    hint: const Text('Select Dispute Category'),
                    items: disputeType
                        .map(
                          (item) => DropdownMenuItem<String>(
                            value: item,
                            child: Text(item),
                          ),
                        )
                        .toList(),
                    validator: (value) =>
                        value == null ? 'Required' : null,
                    onChanged: (value) =>
                        disputeCategory = value.toString(),
                  ),

                  const SizedBox(height: 16),

                  /// Description
                  _label('Description*'),
                  LabelTextFormField(
                    controller: descriptionController,
                    maxLines: 4,
                    hintText:
                        'I created this dispute because I was charged back a certain fee...',
                    validator: (v) =>
                        v!.isEmpty ? 'Required' : null,
                  ),

                  const SizedBox(height: 16),

                  /// Dispute Amount
                  _label('Dispute Amount*'),
                  LabelTextFormField(
                    controller: disputeAmountController,
                    keyboardType: TextInputType.number,
                    hintText: 'NGN 500',
                    validator: (v) =>
                        v!.isEmpty ? 'Required' : null,
                  ),

                  const SizedBox(height: 16),

                  /// Transaction Charge
                  _label('Transaction Charge*'),
                  LabelTextFormField(
                    controller: transactionChargeController,
                    keyboardType: TextInputType.number,
                    hintText: 'NGN 500',
                    validator: (v) =>
                        v!.isEmpty ? 'Required' : null,
                  ),

                  const SizedBox(height: 16),

                  /// Transaction Date
                  _label('Transaction Date*'),
                  LabelTextFormField(
                    readOnly: true,
                    controller: transactionDateController,
                    hintText: 'dd/mm/yyyy',
                    suffixIcon:
                        const Icon(Icons.calendar_today),
                    validator: (v) =>
                        v!.isEmpty ? 'Required' : null,
                    onTap: _pickDate,
                  ),

                  const SizedBox(height: 20),

                  /// Upload Photo
                 /// Inside ListView in your Form, replace the Upload Photo section:

/// Upload Photo
_label('Upload Photo*'),
DottedBorder(
  options: RoundedRectDottedBorderOptions(
    radius: const Radius.circular(10),
    dashPattern: const [6, 4],
  ),
  child: InkWell(
    onTap: _pickImage,
    child: Container(
      height: 150,
      alignment: Alignment.center,
      child: attachment == null
          ? const Text('JPG, PNG format Max. 5MB')
          : Image.file(
              attachment!,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
    ),
  ),
),


                  const SizedBox(height: 30),

                  /// Submit
              NormalButtonWidget(
  buttonText: 'Create New Dispute',
  radius: 10,
  width: double.infinity,
  onpressed: () async {
    if (_formKey.currentState!.validate()) {
      String? fileUrl;

      if (attachment != null) {
        fileUrl = await _disputeController.uploadImage(
          attachment!,
          documentType: 'dispute_attachment',
        );
      }

      final parsedDate = DateFormat('dd/MM/yyyy').parse(transactionDateController.text);

      try {
         _disputeController.createNewDispute(
          disputeType: disputeCategory!,
          description: descriptionController.text.trim(),
          disputeAmount: disputeAmountController.text.trim(),
          transactionCharge: transactionChargeController.text.trim(),
          transactionDate: parsedDate,
          files: fileUrl ?? "",
        );

        // Navigate to Dispute screen after successful creation
       
        Get.snackbar(
          'Success',
          'Dispute created successfully',
          snackPosition: SnackPosition.BOTTOM,
        );
      } catch (e) {
        Get.snackbar(
          'Error',
          'Failed to create dispute',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  },
),

                  ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      transactionDateController.text =
          DateFormat('dd/MM/yyyy').format(picked);
    }
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      isDense: true,
      contentPadding: const EdgeInsets.all(12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

 Future<void> _pickImage() async {
  final picker = ImagePicker();
  final pickedFile = await picker.pickImage(
    source: ImageSource.gallery,
    imageQuality: 80, // compress image to 80% quality
    maxWidth: 2000,
    maxHeight: 2000,
  );

  if (pickedFile != null) {
    setState(() {
      attachment = File(pickedFile.path);
    });
  } else {
    Get.snackbar(
      'No Image',
      'No image selected',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}


}

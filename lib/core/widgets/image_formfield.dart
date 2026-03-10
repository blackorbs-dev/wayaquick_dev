
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../helpers/colors.dart';
import '../helpers/dimensions.dart';

class ImagePickerFormField extends FormField<File?> {
  ImagePickerFormField({
    super.key,
    ImagePickerInputController? controller,
    ValueChanged<File?>? onChanged,
    String? labelText,
    String? status,
    super.validator,
    super.autovalidateMode,
  }) : super(
          initialValue: controller?.value,
          builder: (state) {
            void onChangedHandler(File? value) {
              state.didChange(value);
              if (onChanged != null) {
                onChanged(value);
              }
            }

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ImagePickerField(
                    labelText: labelText ?? 'Select a photo',
                    controller: controller,
                    color: state.hasError
                        ? Colors.red:Colors.grey,
                    onChanged: onChangedHandler,
                  ),
                  status == null? const SizedBox.shrink(): Text(status, style: const TextStyle(),),
                  if (state.hasError) ...[
                    Text(
                      '   ${state.errorText!}',
                      style: const TextStyle(fontSize: 12, color: Colors.red),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            );
          },
        );
}

class ImagePickerField extends StatefulWidget {
  const ImagePickerField({
    Key? key,
    this.controller,
    this.onChanged,
   required this.color ,
    required this.labelText,
  }) : super(key: key);
  final ImagePickerInputController? controller;
  final ValueChanged<File?>? onChanged;
  final Color color;
  final String labelText;

  @override
  State<ImagePickerField> createState() => _ImagePickerFieldState();
}

class _ImagePickerFieldState extends State<ImagePickerField> {
  late ImagePickerInputController controller;

  @override
  void initState() {
    super.initState();

    controller = widget.controller ?? ImagePickerInputController();
    controller.addListener(() {
      widget.onChanged?.call(controller.value);
    });
  }

  @override
  void didUpdateWidget(covariant ImagePickerField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      controller = widget.controller ?? ImagePickerInputController();
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: () async {
        final image = await ImagePicker().pickImage(source: ImageSource.gallery);

        if (image == null) return;
        controller.file = File(image.path);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Text(
                widget.labelText,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black),
              ),
            ),
            SizedBox(
              width: size2.w,
            ),
            Text(
              "*",
              style: TextStyle(
                  fontSize: 17,
                  color: primaryColor,
                  fontWeight: FontWeight.bold),
            )
          ]),
          const SizedBox(height: 5),
          Container(
            height: 60,
            width: double.infinity,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: widget.color, width: 1)),
            child: ValueListenableBuilder(
              valueListenable: controller,
              builder: (_, imageFile, child) =>
                  imageFile == null ? child! : Image.file(imageFile),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle_outline_outlined,),
                  SizedBox(width: 8),
                  Text('Pick image', style: TextStyle()),
                ],
              ),
            ),
          ),
          const SizedBox(height: 5),
           
        ],
      ),
    );
  }
}

class ImagePickerInputController extends ValueNotifier<File?> {
  ImagePickerInputController({File? initialValue}) : super(initialValue);

  String get fileName => value?.path.split('/').last ?? '';

  set file(File newValue) {
    if (newValue.path == value?.path) return;

    value = newValue;
    notifyListeners();
  }
}

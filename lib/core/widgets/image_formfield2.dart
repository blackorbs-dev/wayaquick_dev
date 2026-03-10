import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';


class ImagePickerFormField2 extends FormField<File?> {
  ImagePickerFormField2({
    super.key,
    ImagePickerInputController? controller,
    ValueChanged<File?>? onChanged,
    String? labelText,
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
              padding: const EdgeInsets.symmetric(vertical: 0),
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
                  if (state.hasError) ...[
                    SizedBox(
                      height: 15,
                      child: Text(
                        '   ${state.errorText!}',
                        style: const TextStyle(fontSize: 12, color: Colors.red),
                      ),
                    ),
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
      child: Container(
        height: 40,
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
              Icon(Icons.add,),
             
            ],
          ),
        ),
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

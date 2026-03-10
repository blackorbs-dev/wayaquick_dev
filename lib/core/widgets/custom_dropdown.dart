import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class CustomDropDownWidget extends StatefulWidget {
  const CustomDropDownWidget(
      {super.key,
      required this.items,
      this.validator,
      this.onChanged,
      this.onSaved,
      this.labelText,
      this.hintText,
      this.lableStyle,
      this.withBorder = false,
      this.value});
  final List<DropdownMenuItem<dynamic>> items;
  final String? Function(dynamic)? validator;
  final ValueChanged<dynamic>? onChanged;
  final ValueChanged<dynamic>? onSaved;
  final String? labelText;
  final String? hintText;
  final TextStyle? lableStyle;
  final bool withBorder;
  final dynamic value;

  @override
  State<CustomDropDownWidget> createState() => _CustomDropDownWidgetState();
}

class _CustomDropDownWidgetState extends State<CustomDropDownWidget> {
  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(0),
        borderSide: const BorderSide(
          color: Color.fromRGBO(130, 130, 130, 1),
          width: 0.5,
        ),
      );

  UnderlineInputBorder get _noBorder => const UnderlineInputBorder(
        borderSide: BorderSide(
          color: Color.fromRGBO(130, 130, 130, 1),
          width: 0.5,
        ),
      );
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.labelText != null
            ? Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.labelText!,
                  style: widget.lableStyle ??
                      const TextStyle(
                          // fontWeight: FontWeight.w500,
                          ),
                ))
            : const SizedBox.shrink(),
        widget.withBorder
            ? const SizedBox(
                height: 5,
              )
            : const SizedBox.shrink(),
        DropdownButtonFormField2<dynamic>(
          value: widget.value,
          //focusColor: kPrimaryColor,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.all(12),
            focusedBorder: widget.withBorder ? _border : _noBorder,
            isDense: true,
            enabledBorder: widget.withBorder ? _border : _noBorder,
            disabledBorder: widget.withBorder ? _border : _noBorder,
            errorBorder: widget.withBorder ? _border : _noBorder,
            border: widget.withBorder ? _border : _noBorder,
          ),
          isExpanded: true,
          hint: Text(
            widget.hintText ?? '',
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
          /*  icon: const Icon(
            Icons.arrow_drop_down,
            color: Colors.black45,
          ),
          iconSize: 30,
          style: const TextStyle(
            color: Colors.black,
          ),
          buttonHeight: 50,
          
          buttonPadding: const EdgeInsets.only(left: 0, right: 10),
          dropdownDecoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ), */
          items: widget.items,
          validator: widget.validator,
          onChanged: widget.onChanged,
          onSaved: widget.onSaved,
        ),
      ],
    );
  }
}

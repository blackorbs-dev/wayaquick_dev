import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/dimensions.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.helperText,
    this.validator,
    this.readOnly = false,
    this.onTap,
    this.isDropdownField = false,
    this.showTopLabel = false,
    this.showRequiredSymbol = true,
    this.textController,
    this.suffixIcon,
    this.counterText,
    this.prefixIcon,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.labelText,
    this.topLabelText = '',
    this.width,
    this.textFieldRadius = 8.0,
    this.keyboardType = TextInputType.text,
    this.hintText = '',
    this.maxLength,
    this.inputFormatters,
    this.isPasswordField = false,
    this.errorText = '',
    this.onSaved,
    this.onChanged,
    this.isReferralCode = false,
  });

  final bool isReferralCode;
  final void Function()? onTap;
  final bool isDropdownField, readOnly, showTopLabel, showRequiredSymbol;
  final onSaved;
  final maxLength;
  final void Function(String)? onChanged;
  final width;
  final textFieldRadius;
  final errorText;
  final isPasswordField;
  final textCapitalization;
  final textController;
  final textInputAction;
  final labelText;
  final topLabelText;
  final keyboardType;
  final hintText;
  final String? helperText;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? suffixIcon;
  final String? counterText;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  FocusNode _focusNode = FocusNode();
  DateTime selectedDate = DateTime.now();
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onOnFocusNodeEvent);
  }

  @override
  void dispose() {
    super.dispose();
    _focusNode.dispose();
  }

  _onOnFocusNodeEvent() {
    setState(() {
      // Re-renders
    });
  }

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? Get.width,
      child: Column(
        children: [
          widget.showTopLabel
              ? Row(children: [
                  Text(widget.topLabelText),
                  SizedBox(
                    width: size2.w,
                  ),
                  Text(
                    widget.showRequiredSymbol ? "*" : '',
                    style: TextStyle(fontSize: 17, color: primaryColor, fontWeight: FontWeight.bold),
                  ),
                ])
              : const SizedBox(),
          SizedBox(
            height: 5.h,
          ),
          TextFormField(
            maxLength: widget.maxLength,
            readOnly: widget.readOnly,
            focusNode: _focusNode,
            textInputAction: widget.textInputAction,
            textCapitalization: widget.textCapitalization,
            enableInteractiveSelection: true,
            toolbarOptions: const ToolbarOptions(
              copy: true,
              paste: true,
              cut: true,
              selectAll: true,
            ),
            onChanged: widget.onChanged,
            validator: widget.validator,

            onSaved: widget.onSaved,
            // obscuringCharacter: '●',
            inputFormatters: widget.inputFormatters,

            obscureText: widget.isPasswordField ? _obscureText : false,
            controller: widget.textController,
            keyboardType: widget.keyboardType,
            textAlign: TextAlign.start,
            style: TextStyle(color: Colors.black.withOpacity(.8), fontSize: 14, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              helperText: widget.helperText,
              helperMaxLines: 5,
              helperStyle: const TextStyle(color: Colors.black),
              prefix: const Padding(padding: EdgeInsets.only(left: 14.0)),
              errorMaxLines: 7,
              counterText: widget.counterText,
              errorStyle: const TextStyle(fontSize: 12, height: 0),
              errorText: widget.errorText,
              prefixIcon: widget.prefixIcon,
              suffixIcon: widget.suffixIcon,
              contentPadding: const EdgeInsets.only(left: 5),
              hintText: widget.hintText,
              labelText: widget.labelText,
              floatingLabelBehavior: widget.isReferralCode ? FloatingLabelBehavior.never : FloatingLabelBehavior.auto,
              labelStyle: TextStyle(
                  fontSize: _focusNode.hasFocus ? 14 : 12,
                  color: _focusNode.hasFocus
                      ? widget.errorText == ''
                          ? primaryColor
                          : Colors.red
                      : Colors.black26,
                  fontWeight: _focusNode.hasFocus ? FontWeight.w600 : FontWeight.w600),
              hintStyle: TextStyle(
                fontSize: 12,
                color: Colors.black26.withOpacity(.45),
                fontWeight: FontWeight.w500,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.textFieldRadius),
                borderSide: const BorderSide(
                  color: Color(0xffDADEE3),
                  width: 4,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.black26.withOpacity(.2),
                  width: 1,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    BorderSide(color: widget.errorText == '' ? Colors.black26.withOpacity(.3) : Colors.red, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: widget.errorText == '' ? primaryColor : Colors.red, width: 1),
              ),
              suffix: widget.isPasswordField
                  ? Container(
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(.5)),
                      width: 48,
                      height: 28,
                      child: IconButton(
                        splashColor: Colors.transparent,
                        highlightColor: const Color(0xffFE7A01).withOpacity(.1),
                        splashRadius: 16,
                        onPressed: _toggle,
                        icon: Center(
                          child: FaIcon(
                            _obscureText ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye,
                            size: 14,
                            color: Colors.grey.withOpacity(.8),
                          ),
                        ),
                      ),
                    )
                  : null,
            ),
            onTap: widget.onTap,
          ),
          const SizedBox(
            height: 10,
          )
        ],
      ),
    );
  }
}

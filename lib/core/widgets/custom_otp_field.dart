import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:wayaquick/core/helpers/all_config.dart';

import '../../constants/dark_mode_helper.dart';

class CustomOtpField extends StatefulWidget {
  final onComplete;
  final length;
  final obscureText;
  final pinController;
  final double radius;

  const CustomOtpField({
    Key? key,
    this.onComplete,
    this.obscureText,
    required this.pinController,
    this.length = 4,
    this.radius = 10,
  }) : super(key: key);

  @override
  _CustomOtpFieldState createState() => _CustomOtpFieldState();

  @override
  String toStringShort() => 'Rounded With Cursor';
}

class _CustomOtpFieldState extends State<CustomOtpField> {
  final focusNode = FocusNode();

  @override
  void dispose() {
    // widget.pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var focusedBorderColor = primaryColor;
    var fillColor = getAppColor(Colors.white);
    var borderColor = Colors.grey.withOpacity(.5);

    final defaultPinTheme = PinTheme(
      width: 46,
      height: 46,
      margin: const EdgeInsetsDirectional.all(8.0),
      textStyle: GoogleFonts.poppins(
        fontSize: 22,
        color: brandColorDark,
      ),
      decoration: BoxDecoration(
        color: brandColorLight,
        borderRadius: BorderRadius.circular(widget.radius),
        border: Border.all(color: borderColor),
      ),
    );

    return Pinput(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      length: widget.length,
      controller: widget.pinController,
      focusNode: focusNode,
      obscureText: widget.obscureText,
      showCursor: false,

      // androidSmsAutofillMethod: AndroidSmsAutofillMethod.smsRetrieverApi,
      defaultPinTheme: defaultPinTheme,
      validator: (value) {
        return null;
      },
      // onClipboardFound: (value) {
      //   debugPrint('onClipboardFound: $value');
      //   widget.pinController.setText(value);
      // },
      hapticFeedbackType: HapticFeedbackType.lightImpact,
      onCompleted: debugPrint,
      cursor: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: size6.w),
            width: 22,
            height: 1,
            color: focusedBorderColor,
          ),
        ],
      ),
      focusedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration!.copyWith(
          borderRadius: BorderRadius.circular(widget.radius),
          border: Border.all(color: focusedBorderColor),
        ),
      ),
      submittedPinTheme: defaultPinTheme.copyWith(
        decoration: defaultPinTheme.decoration!.copyWith(
          color: fillColor,
          borderRadius: BorderRadius.circular(widget.radius),
          border: Border.all(color: focusedBorderColor),
        ),
      ),
      errorPinTheme: defaultPinTheme.copyBorderWith(
        border: Border.all(color: Colors.redAccent),
      ),
    );
  }
}

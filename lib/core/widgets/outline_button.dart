import 'package:flutter/material.dart';
import 'package:wayaquick/constants/colors.dart';

import '../../constants/dark_mode_helper.dart';

class OutlineButtonWidget extends StatelessWidget {
  final String buttonText;
  final double width;
  final Function onpressed;
  final TextStyle? textStyle;

  const OutlineButtonWidget({
    Key? key,
    required this.buttonText,
    required this.width,
    required this.onpressed,
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: kPrimaryColor, width: 1),
        boxShadow: [BoxShadow(color: getAppColor(Colors.black26), offset: const Offset(0, 4), blurRadius: 5.0)],
        borderRadius: BorderRadius.circular(25),
      ),
      child: ElevatedButton(
        style: ButtonStyle(
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25.0),
            ),
          ),
          minimumSize: WidgetStateProperty.all(Size(width, 50)),
          backgroundColor: WidgetStateProperty.all(getAppColor(Colors.white)),
          // elevation: MaterialStateProperty.all(3),
          shadowColor: WidgetStateProperty.all(Colors.transparent),
        ),
        onPressed: () {
          onpressed();
        },
        child: Padding(
          padding: const EdgeInsets.only(
            top: 10,
            bottom: 10,
          ),
          child: Text(
            buttonText,
            style: textStyle ??
                const TextStyle(
                  fontSize: 18,
                  color: kPrimaryColor,
                ),
          ),
        ),
      ),
    );
  }
}

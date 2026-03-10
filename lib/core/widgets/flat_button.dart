import 'package:flutter/material.dart';

import '../../constants/dark_mode_helper.dart';

class Flatbutton extends StatelessWidget {
  const Flatbutton({
    Key? key,
    required this.text,
    this.radius = 20,
    required this.onpressed,
    this.textStyle,
    this.loading = false,
  }) : super(key: key);

  final String text;
  final double radius;
  final Function() onpressed;
  final TextStyle? textStyle;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      child: loading
          ? SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(getAppColor(Colors.white)),
              ),
            )
          : Text(text, style: textStyle ?? const TextStyle(fontSize: 14)),
      style: ButtonStyle(
        foregroundColor: MaterialStateProperty.all<Color>(getAppColor(Colors.white)),
        backgroundColor: MaterialStateProperty.all<Color>(Colors.red),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
            side: const BorderSide(color: Colors.red),
          ),
        ),
      ),
      onPressed: () {
        if (loading) {
        } else {
          onpressed();
        }
      },
    );
  }
}

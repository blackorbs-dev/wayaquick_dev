import 'package:flutter/material.dart';
import 'package:wayaquick/constants/app_colors.dart';
import 'package:wayaquick/constants/colors.dart';

import '../../constants/dark_mode_helper.dart';

class NormalButtonWidget extends StatelessWidget {
  final String buttonText;
  final double width;
  final Function onpressed;
  final bool loading;
  final double radius;

  const NormalButtonWidget(
      {Key? key,
      required this.buttonText,
      required this.width,
      required this.onpressed,
      this.radius = 0,
      this.loading = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // ignore: prefer_const_literals_to_create_immutables
        boxShadow: [BoxShadow(color: getAppColor(Colors.black26), offset: const Offset(0, 4), blurRadius: 5.0)],

        color: kPrimaryColor,
      ),
      child: ElevatedButton(
        style: ButtonStyle(
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
          minimumSize: WidgetStateProperty.all(Size(width, 50)),
          backgroundColor: WidgetStateProperty.all(AppColors.primary),
          // elevation: MaterialStateProperty.all(3),
          shadowColor: WidgetStateProperty.all(Colors.transparent),
        ),
        onPressed: () {
          if (loading) {
          } else {
            onpressed();
          }
        },
        child: Padding(
          padding: const EdgeInsets.only(
            top: 10,
            bottom: 10,
          ),
          child: loading
              ? SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(getAppColor(Colors.white)),
                  ),
                )
              : Text(
                  buttonText,
                  style: TextStyle(
                    fontSize: 18,
                    // fontWeight: FontWeight.w700,
                    color: getAppColor(Colors.white),
                  ),
                ),
        ),
      ),
    );
  }
}

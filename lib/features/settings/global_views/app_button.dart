import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/Theme/app_color.dart';
import '../../../constants/app_styles.dart';
import '../../../constants/dark_mode_helper.dart';


class AppButton extends StatefulWidget {
  const AppButton({
    Key? key,
    required this.title,
    this.onPressed,
    this.bckgrndColor = AppColors.primary,
    this.borderRadius = 10,
    this.border,
    this.width = double.infinity,
    this.padding = const EdgeInsets.symmetric(vertical: 16),
    this.fontSize = 16,
    this.fontColor = Colors.white,
    this.leading, this.enabled = true
  }) : super(key: key);
  final String title;
  final Function()? onPressed;
  final double borderRadius;
  final Color bckgrndColor;
  final Color fontColor;
  final EdgeInsets padding;
  final double? width;
  final double fontSize;
  final Border? border;
  final Widget? leading;
  final bool enabled;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool loading = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        if(widget.enabled){
          setState(() {
            loading = true;
          });
          await widget.onPressed!();
          setState(() {
            loading = false;
          });
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: widget.padding,
            width: widget.width,
            decoration: BoxDecoration(
                color: widget.enabled ? widget.bckgrndColor : Colors.grey,
                border: widget.border,
                borderRadius: BorderRadius.circular(widget.borderRadius)),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if(widget.leading != null) widget.leading!,
                  Stack(
                    children: [
                      Opacity(
                        opacity: loading ? 0 : 1,
                        child: Text(
                          widget.title,
                          textAlign: TextAlign.center,
                          style: Get.theme.textTheme.bodyLarge!.copyWith(
                            color: widget.fontColor,
                            fontSize: widget.fontSize * Get.textScaleFactor * 0.90,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Opacity(
                            opacity: !loading ? 0 : 1,
                            child: SizedBox.square(
                              dimension: widget.fontSize,
                              child: CircularProgressIndicator(
                                color: widget.fontColor,
                                strokeWidth: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AppOutlineButton extends StatelessWidget {
  const AppOutlineButton({
    Key? key,
    required this.title,
    this.onPressed,
    this.borderRadius = 10,
    this.border,
    this.width = double.infinity,
    this.padding = const EdgeInsets.symmetric(vertical: 16),
    this.fontSize = 16,
    this.fontColor = AppColors.bostonUniRed,
  }) : super(key: key);
  final String title;
  final Function()? onPressed;
  final double borderRadius;
  final Color fontColor;
  final EdgeInsets padding;
  final double? width;
  final double fontSize;
  final Border? border;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: padding,
        side: const BorderSide(
          width: 1.5,
          color: AppColors.bostonUniRed,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: Get.theme.textTheme.bodyLarge!.copyWith(
          color: fontColor,
          fontSize: fontSize,
        ),
      ),
    );
  }
}

class _TextButton extends StatelessWidget {
  final String text;
  final String subtitle;
  final Function() onPressed;
  const _TextButton({required this.text, required this.onPressed, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: EdgeInsets.only(left: Get.width*0.025,right: Get.width*0.025),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: getAppColor(Colors.grey).withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
            border: Border.all(color: getAppColor(Colors.white), width: 1),
            color: getAppColor(Colors.white),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: Get.width*0.7,
                child: Padding(
                  padding: EdgeInsets.only(left: Get.width*0.025),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: Get.height*0.01,
                        ),
                        Text(
                          text,
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: AppTextStyle.bodyText1.copyWith(color: getAppColor(Colors.black),fontSize: Get.width*0.04,fontWeight: FontWeight.w600),
                        ),
                        SizedBox(
                          height: Get.height*0.01,
                        ),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: AppTextStyle.bodyText1.copyWith(color: getAppColor(Colors.black)),
                        ),
                        SizedBox(
                          height: Get.height*0.01,
                        ),
                      ]
                  ),
                ),
              ),

              IconButton(
                  onPressed: onPressed,
                  padding: EdgeInsets.zero,
                  icon: Icon(Icons.arrow_forward_ios_rounded, color: getAppColor(Colors.black), size: Get.width*0.04,)
              )
            ],
          ),
        ),
      ),
    );
  }
}

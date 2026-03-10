import 'package:flutter/material.dart';
import 'package:wayaquick/core/Theme/app_color.dart';

import '../../constants/dark_mode_helper.dart';
import '../helpers/custom_svg.dart';

class DashboardItem extends StatefulWidget {
  final String icon;
  final String text;
  final String? subtitle;
  final Function()? onTap;
  final bool? useSubtitle;
  final bool? useColoring;

  final TextStyle? subtitleStyle;
  final TextStyle? textStyle;

  const DashboardItem({
    Key? key,
    required this.icon,
    required this.text,
    this.useSubtitle = true,
    this.useColoring = false,
    this.onTap,
    this.subtitle,
    this.subtitleStyle,
    this.textStyle,
  }) : super(key: key);
  @override
  DashboardItemState createState() => DashboardItemState();
}

class DashboardItemState extends State<DashboardItem> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        elevation: 5,
        color: getAppColor(AppColors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            gradient: widget.useColoring ?? false
                ? const LinearGradient(
                    colors: [
                      Color(0xFFF66733),
                      Color(0xFFFF2500),
                    ], // Define gradient colors
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  )
                : null,
            color: widget.useColoring ?? false ? null : getAppColor(AppColors.white),
            /*  border: Border.all(
              color: getAppColor(AppColors.white),
              width: 1,
            ), */
            borderRadius: BorderRadius.circular(10),
          ),
          height: 124,
          child: InkWell(
            onTap: widget.onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                const SizedBox(
                  height: 2,
                ),
                Align(
                  alignment: Alignment.center,
                  child: CustomSvg(
                    assetName: 'assets/images/${widget.icon}.svg',
                    width: widget.useSubtitle! ? 35 : 50,
                    height: widget.useSubtitle! ? 35 : 50,
                  ),
                ),
                Text(
                  widget.text,
                  textAlign: TextAlign.center,
                  style: widget.textStyle ??
                      Theme.of(context).textTheme.headlineMedium?.copyWith(color: primaryColor, fontSize: 11),
                  // style: widget.useSubtitle!
                  //     ? Theme.of(context)
                  //         .textTheme
                  //         .headline4
                  //         ?.copyWith(color: kPrimaryColor, fontSize: 13)
                  //     : Theme.of(context)
                  //         .textTheme
                  //         .headline4
                  //         ?.copyWith(fontSize: 12),
                ),
                widget.useSubtitle!
                    ? Text(
                        widget.subtitle!,
                        textAlign: TextAlign.center,
                        style: widget.subtitleStyle ??
                            Theme.of(context).textTheme.bodyMedium?.copyWith(color: primaryColor, fontSize: 10),
                      )
                    : const SizedBox.shrink(),
                const SizedBox(
                  height: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

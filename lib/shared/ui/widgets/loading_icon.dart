import 'package:flutter/material.dart';
import 'package:wayaquick/tooling/preview/app_preview.dart';

/// Small loading indicator used inside shared controls (e.g. buttons).
class LoadingIcon extends StatelessWidget {
  @AppPreview(name: 'LoadingIcon')
  const LoadingIcon({
    super.key,
    this.size = 18,
    this.strokeWidth = 2,
    this.color,
  });

  final double size;
  final double strokeWidth;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: color == null
            ? null
            : AlwaysStoppedAnimation<Color>(color!),
      ),
    );
  }
}

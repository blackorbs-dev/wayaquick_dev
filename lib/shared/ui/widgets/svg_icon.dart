import 'package:flutter/material.dart';
import 'package:wayaquick/gen/assets.gen.dart';

/// Lightweight wrapper around [SvgGenImage] to keep icon rendering consistent.
class SvgIcon extends StatelessWidget {
  const SvgIcon(
    this.icon, {
    super.key,
    this.size = 20,
    this.color,
    this.fit = BoxFit.contain,
    this.semanticLabel,
  });

  final SvgGenImage icon;
  final double size;
  final Color? color;
  final BoxFit fit;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return icon.svg(
      width: size,
      height: size,
      fit: fit,
      semanticsLabel: semanticLabel,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(color!, BlendMode.srcIn),
    );
  }
}

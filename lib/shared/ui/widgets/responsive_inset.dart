import 'package:flutter/material.dart';

/// Constrains child to a readable max width while preserving edge padding.
class ResponsiveInset extends StatelessWidget {
  const ResponsiveInset({
    super.key,
    required this.child,
    this.maxContentWidth = 1120,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
  });

  final Widget child;
  final double maxContentWidth;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final contentWidth = width > maxContentWidth ? maxContentWidth : width;

        return Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: contentWidth,
            child: Padding(padding: padding, child: child),
          ),
        );
      },
    );
  }
}

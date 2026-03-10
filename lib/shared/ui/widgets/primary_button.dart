import 'package:flutter/material.dart';
import 'package:wayaquick/core/theme/theme_extensions.dart';
import 'package:wayaquick/gen/assets.gen.dart';
import 'package:wayaquick/tooling/preview/app_preview.dart';

import 'loading_icon.dart';
import 'svg_icon.dart';

class PrimaryButton extends BaseButton {
  PrimaryButton.text({
    super.key,
    required String text,
    required super.onPressed,
    super.enabled,
    super.width,
    super.height,
    super.cornerRadius,
    super.padding,
    super.color,
  }) : super(childBuilder: (_) => _ButtonText(text));

  PrimaryButton.icon({
    super.key,
    required String text,
    required SvgGenImage icon,
    required super.onPressed,
    super.enabled,
    super.width,
    super.height,
    super.cornerRadius,
    super.padding,
    super.color,
  }) : super(
         childBuilder: (color) => _IconAndText(
           text: text,
           icon: SvgIcon(icon, size: 18, color: color),
         ),
       );

  PrimaryButton.loader({
    super.key,
    required String text,
    required super.onPressed,
    bool isLoading = false,
    String? loadingText,
    SvgGenImage? icon,
    bool enabled = true,
    super.width,
    super.height,
    super.cornerRadius,
    super.padding,
    super.color,
  }) : super(
         enabled: enabled && !isLoading,
         childBuilder: (color) => _LoaderAndText(
           text: text,
           isLoading: isLoading,
           loadingText: loadingText,
           icon: icon,
           color: color,
         ),
       );
}

@AppPreview()
Widget primaryButtonPreview() {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      PrimaryButton.text(
        text: 'Primary Button',
        onPressed: () {},
      ),
      const SizedBox(height: 16),
      PrimaryButton.icon(
        text: 'Primary Button',
        icon: Assets.icons.logOut,
        onPressed: () {},
      ),
      const SizedBox(height: 16),
      PrimaryButton.loader(
        text: 'Primary Button',
        isLoading: true,
        onPressed: () {},
      ),
    ],
  );
}

class BaseButton extends StatelessWidget {
  const BaseButton({
    super.key,
    required this.onPressed,
    this.enabled = true,
    this.width = double.infinity,
    this.height = 48,
    this.cornerRadius = 8,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    this.color,
    required this.childBuilder,
  });

  final VoidCallback onPressed;
  final bool enabled;
  final double? width;
  final double? height;
  final double cornerRadius;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Widget Function(Color foregroundColor) childBuilder;

  @override
  Widget build(BuildContext context) {
    final foregroundColor = enabled
        ? context.colors.onPrimary
        : context.colors.onPrimary.withValues(alpha: 0.7);

    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          minimumSize: Size(width ?? 0, height ?? 0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cornerRadius),
          ),
          textStyle: context.textStyles.bodyMedium,
          foregroundColor: foregroundColor,
          disabledForegroundColor: foregroundColor,
          backgroundColor: color ?? context.colors.primary,
          padding: padding,
        ),
        onPressed: enabled ? onPressed : null,
        child: childBuilder(foregroundColor),
      );
  }
}

class _ButtonText extends StatelessWidget {
  const _ButtonText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, maxLines: 1, overflow: TextOverflow.ellipsis);
  }
}

class _IconAndText extends StatelessWidget {
  const _IconAndText({
    required this.icon,
    required this.text,
    super.key,
  });

  final Widget icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        const SizedBox(width: 8),
        Flexible(child: _ButtonText(text)),
      ],
    );
  }
}

class _LoaderAndText extends StatelessWidget {
  const _LoaderAndText({
    required this.text,
    required this.isLoading,
    this.loadingText,
    this.icon,
    this.color,
  });

  final String text;
  final bool isLoading;
  final String? loadingText;
  final SvgGenImage? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final Widget child;

    if (isLoading) {
      child = loadingText == null
          ? LoadingIcon(
              key: const ValueKey('loading-only'),
              size: 18,
              color: color,
            )
          : _IconAndText(
              key: const ValueKey('loading-with-text'),
              icon: LoadingIcon(size: 18, color: color),
              text: loadingText!,
            );
    } else {
      child = icon == null
          ? _ButtonText(
              key: const ValueKey('text-only'),
              text,
            )
          : _IconAndText(
              key: const ValueKey('icon-with-text'),
              icon: SvgIcon(icon!, size: 18, color: color),
              text: text,
            );
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (child, animation) =>
          FadeTransition(opacity: animation, child: child),
      child: child,
    );
  }
}

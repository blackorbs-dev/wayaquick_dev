import 'package:flutter/material.dart';
import 'package:wayaquick/core/theme/theme_extensions.dart';

import 'responsive_inset.dart';

class MainScaffold extends StatelessWidget {
  const MainScaffold({
    super.key,
    required this.title,
    this.subtitle,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    required this.body,
    this.actions = const [],
    this.showBottomDivider = true,
  });

  final String title;
  final String? subtitle;
  final EdgeInsetsGeometry padding;
  final Widget body;
  final List<Widget> actions;
  final bool showBottomDivider;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          ResponsiveInset(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: MainAppBar(
              title: title,
              subtitle: subtitle,
              actions: actions,
            ),
          ),
          Divider(color: context.colors.divider, height: 1),
          Expanded(
            child: ResponsiveInset(padding: padding, child: body),
          ),
          if (showBottomDivider)
            Divider(color: context.colors.divider, height: 1),
        ],
      ),
    );
  }
}

class MainAppBar extends StatelessWidget {
  const MainAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions = const [],
  });

  final String title;
  final String? subtitle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.textStyles.titleLarge?.copyWith(
                  color: context.colors.textPrimary,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: context.textStyles.bodyMedium?.copyWith(
                    color: context.colors.textMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (actions.isNotEmpty) ...[
          const SizedBox(width: 12),
          Row(children: actions),
        ],
      ],
    );
  }
}

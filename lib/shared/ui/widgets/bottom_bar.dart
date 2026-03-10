import 'package:flutter/material.dart';
import 'package:wayaquick/core/theme/theme_extensions.dart';
import 'package:wayaquick/gen/assets.gen.dart';
import 'package:wayaquick/tooling/preview/app_preview.dart';

import 'svg_icon.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.items,
    required this.currentRoute,
    required this.onDestinationSelected,
    this.backgroundColor,
  }) : assert(items.length >= 2, 'BottomNavBar requires at least two items');

  final List<BottomNavBarItem> items;
  final String currentRoute;
  final ValueChanged<String> onDestinationSelected;
  final Color? backgroundColor;

  int _indexFromRoute(String route) {
    final index = items.indexWhere((item) => item.route == route);
    return index < 0 ? 0 : index;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final currentIndex = _indexFromRoute(currentRoute);

    return NavigationBar(
      selectedIndex: currentIndex,
      height: 68,
      backgroundColor: backgroundColor ?? colors.surface,
      indicatorColor: Colors.transparent,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        return context.textStyles.bodySmall?.copyWith(
          color: states.contains(WidgetState.selected)
              ? colors.primary
              : colors.textMuted,
        );
      }),
      labelPadding: EdgeInsets.zero,
      onDestinationSelected: (index) {
        onDestinationSelected(items[index].route);
      },
      destinations: List.generate(
        items.length,
        (index) {
          final item = items[index];
          return NavigationDestination(
            label: item.label,
            icon: _NavIcon(icon: item.icon, active: false),
            selectedIcon: _NavIcon(
              icon: item.activeIcon ?? item.icon,
              active: true,
            ),
          );
        },
      ),
    );
  }
}

@AppPreview()
Widget bottomNavBarPreview() {
  return Scaffold(
    bottomNavigationBar: BottomNavBar(
      currentRoute: '/home',
      onDestinationSelected: (route) {
      },
      items: [
        BottomNavBarItem(
          label: 'Home',
          route: '/home',
          icon: Assets.icons.house,
        ),
        BottomNavBarItem(
          label: 'Transactions',
          route: '/transactions',
          icon: Assets.icons.creditCard,
        ),
        BottomNavBarItem(
          label: 'Notifications',
          route: '/notifications',
          icon: Assets.icons.bell,
        ),
        BottomNavBarItem(
          label: 'Settings',
          route: '/settings',
          icon: Assets.icons.userSetting,
        ),
      ],
    ),
  );
}

@immutable
class BottomNavBarItem {
  const BottomNavBarItem({
    required this.label,
    required this.route,
    required this.icon,
    this.activeIcon,
  });

  final String label;
  final String route;
  final SvgGenImage icon;
  final SvgGenImage? activeIcon;
}

class _NavIcon extends StatefulWidget {
  const _NavIcon({
    required this.icon,
    required this.active,
  });

  final SvgGenImage icon;
  final bool active;

  @override
  State<_NavIcon> createState() => _NavIconState();
}

class _NavIconState extends State<_NavIcon> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
    _scale = Tween<double>(begin: 1, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    if (widget.active) {
      _controller.value = 1;
    }
  }

  @override
  void didUpdateWidget(covariant _NavIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.active && widget.active) {
      _controller.forward(from: 0);
    } else if (oldWidget.active && !widget.active) {
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final iconColor = widget.active ? colors.primary : colors.textMuted;

    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) => Transform.scale(
        scale: widget.active ? _scale.value : 1,
        child: child,
      ),
      child: SvgIcon(widget.icon, size: 22, color: iconColor),
    );
  }
}

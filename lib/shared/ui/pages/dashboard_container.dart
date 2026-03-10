import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wayaquick/gen/assets.gen.dart';
import '../widgets/bottom_bar.dart';
import '../widgets/responsive_inset.dart';

class DashboardContainer extends StatelessWidget {
  const DashboardContainer({super.key, required this.body});

  final Widget body;

  static final items = <BottomNavBarItem>[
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
    )
  ];

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).uri.path;
    final homeRoute = items.first.route;

    return Scaffold(
      body: SafeArea(child: body),
      bottomNavigationBar: ResponsiveInset(
          padding: EdgeInsets.zero,
          child: BottomNavBar(
            currentRoute: currentRoute,
            onDestinationSelected: (route) {
              if (route == currentRoute) return;

              // Keep Home as the base of the stack:
              // - Home -> other tab: push
              // - other tab -> other tab: replace
              // - any tab -> Home: go Home
              if (route == homeRoute) {
                context.go(homeRoute);
                return;
              }

              if (currentRoute == homeRoute) {
                context.push(route);
              } else {
                context.replace(route);
              }
            },
            items: items,
          )
      ),
    );
  }
}

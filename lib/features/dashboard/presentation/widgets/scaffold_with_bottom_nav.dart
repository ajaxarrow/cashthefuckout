import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithBottomNav extends StatelessWidget {
  final Widget child;
  const ScaffoldWithBottomNav({super.key, required this.child});

  static const _tabs = [
    (path: '/dashboard',        icon: Icons.home_outlined,         activeIcon: Icons.home,              label: 'Home'),
    (path: '/funding-periods',  icon: Icons.calendar_month_outlined, activeIcon: Icons.calendar_month,  label: 'Periods'),
    (path: '/expenses/add',     icon: Icons.add_circle_outline,    activeIcon: Icons.add_circle,        label: 'Add'),
    (path: '/analytics',        icon: Icons.bar_chart_outlined,    activeIcon: Icons.bar_chart,         label: 'Analytics'),
    (path: '/accounts',         icon: Icons.account_balance_wallet_outlined, activeIcon: Icons.account_balance_wallet, label: 'Accounts'),
  ];

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final currentIndex = _currentIndex(location);

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (i) => context.go(_tabs[i].path),
        destinations: _tabs.map((tab) => NavigationDestination(
          icon: Icon(tab.icon),
          selectedIcon: Icon(tab.activeIcon),
          label: tab.label,
        )).toList(),
      ),
    );
  }

  int _currentIndex(String location) {
    for (var i = 0; i < _tabs.length; i++) {
      if (location.startsWith(_tabs[i].path)) return i;
    }
    return 0;
  }
}

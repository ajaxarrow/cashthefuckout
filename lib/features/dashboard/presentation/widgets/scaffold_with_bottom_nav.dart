import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:cashthefuckout/features/expenses/presentation/screens/spending_history_screen.dart';
import 'package:cashthefuckout/features/funding_periods/presentation/screens/funding_periods_screen.dart';
import 'package:cashthefuckout/features/profile/presentation/screens/profile_screen.dart';

class ScaffoldWithBottomNav extends StatefulWidget {
  final Widget child;
  const ScaffoldWithBottomNav({super.key, required this.child});

  @override
  State<ScaffoldWithBottomNav> createState() => _ScaffoldWithBottomNavState();
}

class _ScaffoldWithBottomNavState extends State<ScaffoldWithBottomNav> {
  PageController? _pageController;
  double _dragStartX = 0;
  double _dragStartY = 0;
  bool _isAnimating = false;
  bool _wasPreviouslyOnSubRoute = false;
  int _lastMainNavIndex = 0;

  static const _swipeRoutes = [
    '/dashboard',
    '/funding-periods',
    '/expenses/history',
    '/profile',
  ];

  static final _tabs = [
    _Tab(path: '/dashboard',        label: 'HOME',   icon: PhosphorIcons.house),
    _Tab(path: '/funding-periods',  label: 'BUDGET', icon: PhosphorIcons.calendarBlank),
    _Tab(path: '/expenses/add',     label: 'ADD',    icon: PhosphorIcons.plusCircle, isCenter: true),
    _Tab(path: '/expenses/history', label: 'CRIMES', icon: PhosphorIcons.skull),
    _Tab(path: '/profile',          label: 'PROFILE',icon: PhosphorIcons.userCircle),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final location = GoRouterState.of(context).uri.path;
    final swipeIndex = _swipeIndex(location);

    // Keep track of which main tab was last active so sub-routes inherit it
    // (e.g. /accounts opened from Profile stays highlighted under PROFILE).
    for (var i = 0; i < _tabs.length; i++) {
      if (location.startsWith(_tabs[i].path)) {
        _lastMainNavIndex = i;
        break;
      }
    }

    if (swipeIndex >= 0 && _wasPreviouslyOnSubRoute) {
      _pageController?.dispose();
      _pageController = null;
    }
    _wasPreviouslyOnSubRoute = swipeIndex < 0;
  }

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  PageController _ensureController(int initialPage) =>
      _pageController ??= PageController(initialPage: initialPage);

  Future<void> _swipeTo(int targetIndex, PageController ctrl) async {
    _isAnimating = true;
    await ctrl.animateToPage(
      targetIndex,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    if (!mounted) return;
    _isAnimating = false;
    context.go(_swipeRoutes[targetIndex]);
  }

  int _swipeIndex(String location) => _swipeRoutes.indexOf(location);

  int _navIndex(String location) {
    for (var i = 0; i < _tabs.length; i++) {
      if (location.startsWith(_tabs[i].path)) return i;
    }
    return _lastMainNavIndex;
  }

  void _onNavTap(int navIndex) {
    final tab = _tabs[navIndex];
    context.go(tab.path);
    final swipeIdx = _swipeRoutes.indexOf(tab.path);
    if (swipeIdx >= 0 && _pageController != null && _pageController!.hasClients) {
      _isAnimating = true;
      _pageController!.animateToPage(
        swipeIdx,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      ).then((_) {
        if (mounted) _isAnimating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // uri.path updates correctly on both go() and push(); matchedLocation only updates on go()
    final location = GoRouterState.of(context).uri.path;
    final swipeIndex = _swipeIndex(location);
    final navIndex = _navIndex(location);

    Widget body;
    if (swipeIndex >= 0) {
      final ctrl = _ensureController(swipeIndex);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_isAnimating) return;
        if (mounted && ctrl.hasClients) {
          final current = ctrl.page?.round() ?? swipeIndex;
          if (current != swipeIndex) ctrl.jumpToPage(swipeIndex);
        }
      });
      // Listener observes raw pointer events without joining the gesture arena,
      // so it never blocks taps/buttons inside the child screens.
      body = Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (e) {
          _dragStartX = e.localPosition.dx;
          _dragStartY = e.localPosition.dy;
        },
        onPointerUp: (e) {
          if (_isAnimating) return;
          final dx = e.localPosition.dx - _dragStartX;
          final dy = (e.localPosition.dy - _dragStartY).abs();
          if (dx.abs() > 60 && dx.abs() > dy) {
            int targetIndex = swipeIndex;
            if (dx < 0 && swipeIndex < _swipeRoutes.length - 1) {
              targetIndex = swipeIndex + 1;
            } else if (dx > 0 && swipeIndex > 0) {
              targetIndex = swipeIndex - 1;
            }
            if (targetIndex != swipeIndex && ctrl.hasClients) {
              _swipeTo(targetIndex, ctrl);
            }
          }
        },
        child: PageView(
          controller: ctrl,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            DashboardScreen(),
            FundingPeriodsScreen(),
            SpendingHistoryScreen(),
            ProfileScreen(),
          ],
        ),
      );
    } else {
      body = widget.child;
    }

    return Scaffold(
      body: body,
      bottomNavigationBar: _BrutalistNavBar(
        currentIndex: navIndex,
        tabs: _tabs,
        onTap: _onNavTap,
      ),
    );
  }
}

class _Tab {
  final String path;
  final String label;
  final PhosphorIconData Function([PhosphorIconsStyle]) icon;
  final bool isCenter;
  const _Tab({
    required this.path,
    required this.label,
    required this.icon,
    this.isCenter = false,
  });
}

class _BrutalistNavBar extends StatelessWidget {
  final int currentIndex;
  final List<_Tab> tabs;
  final void Function(int) onTap;

  const _BrutalistNavBar({
    required this.currentIndex,
    required this.tabs,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      decoration: BoxDecoration(
        color: AppColors.dark,
        border: Border(top: BorderSide(color: AppColors.border, width: 2)),
      ),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final tab = tabs[i];
          final isActive = i == currentIndex;

          if (tab.isCenter) {
            return Expanded(
              child: GestureDetector(
                onTap: () => onTap(i),
                child: Center(
                  child: Container(
                    width: 52,
                    height: 52,
                    color: AppColors.secondary,
                    child: Center(
                      child: PhosphorIcon(
                        tab.icon(PhosphorIconsStyle.bold),
                        color: AppColors.dark,
                        size: 28,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }

          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              child: Container(
                decoration: isActive
                    ? BoxDecoration(
                        border: Border(
                          top: BorderSide(color: AppColors.secondary, width: 3),
                        ),
                      )
                    : null,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PhosphorIcon(
                      tab.icon(PhosphorIconsStyle.bold),
                      color: isActive ? AppColors.secondary : Colors.white,
                      size: 26,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      tab.label,
                      style: TextStyle(
                        fontFamily: 'Courier New',
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                        color: isActive ? AppColors.secondary : Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

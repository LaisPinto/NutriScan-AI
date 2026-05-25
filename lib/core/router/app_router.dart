import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../localization/locale_keys.g.dart';
import 'route_names.dart';

import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/scanner/presentation/pages/scanner_page.dart';
import '../../features/history/presentation/pages/history_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/onboarding/presentation/pages/splash_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: RouteNames.splash,
      name: RouteNames.splashName,
      builder: (_, __) => const SplashPage(),
    ),
    GoRoute(
      path: RouteNames.onboarding,
      name: RouteNames.onboardingName,
      builder: (_, __) => const OnboardingPage(),
    ),
    ShellRoute(
      builder: (context, state, child) => _MainShell(child: child),
      routes: [
        GoRoute(
          path: RouteNames.dashboard,
          name: RouteNames.dashboardName,
          builder: (_, __) => const DashboardPage(),
        ),
        GoRoute(
          path: RouteNames.scanner,
          name: RouteNames.scannerName,
          builder: (_, __) => const ScannerPage(),
        ),
        GoRoute(
          path: RouteNames.history,
          name: RouteNames.historyName,
          builder: (_, __) => const HistoryPage(),
        ),
        GoRoute(
          path: RouteNames.profile,
          name: RouteNames.profileName,
          builder: (_, __) => const ProfilePage(),
        ),
      ],
    ),
  ],
);

class _MainShell extends StatelessWidget {
  final Widget child;
  const _MainShell({required this.child});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final currentIndex = _indexForPath(location);

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (i) => _onTap(context, i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: LocaleKeys.nav_home.tr(),
          ),
          NavigationDestination(
              icon: const Icon(Icons.qr_code_scanner_outlined),
              selectedIcon: const Icon(Icons.qr_code_scanner),
              label: LocaleKeys.nav_scanner.tr()),
          NavigationDestination(
              icon: const Icon(Icons.history_outlined),
              selectedIcon: const Icon(Icons.history),
              label: LocaleKeys.nav_history.tr()),
          NavigationDestination(
              icon: const Icon(Icons.person_outline),
              selectedIcon: const Icon(Icons.person),
              label: LocaleKeys.nav_profile.tr()),
        ],
      ),
    );
  }

  int _indexForPath(String path) {
    if (path.startsWith(RouteNames.dashboard)) return 0;
    if (path.startsWith(RouteNames.scanner)) return 1;
    if (path.startsWith(RouteNames.history)) return 2;
    if (path.startsWith(RouteNames.profile)) return 3;
    return 0;
  }

  void _onTap(BuildContext context, int index) {
    final paths = [
      RouteNames.dashboard,
      RouteNames.scanner,
      RouteNames.history,
      RouteNames.profile
    ];
    context.go(paths[index]);
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/notification/presentation/notification_screen.dart';
import '../features/setting/presentation/setting_screen.dart';
import '../loading_screen.dart';
import '../navigation_screen.dart';

final class Routes {
  Routes._();

  static const String loading = '/loading';
  static const String notices = '/notices';
  static const String settings = '/settings';
}

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: Routes.loading,
  routes: [
    GoRoute(
      path: Routes.loading,
      pageBuilder: (context, state) => const NoTransitionPage(child: Loading()),
    ),
    StatefulShellRoute.indexedStack(
      pageBuilder: (context, state, navigationShell) => CustomTransitionPage(
        key: state.pageKey,
        transitionDuration: const Duration(milliseconds: 380),
        child: NavigationScreen(navigationShell: navigationShell),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.03),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.notices,
              builder: (context, state) => const NotificationScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.settings,
              builder: (context, state) => const SettingScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);

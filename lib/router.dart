import 'package:aixsense/screens/alerts.dart';
import 'package:aixsense/screens/connect.dart';
import 'package:aixsense/screens/history.dart';
import 'package:aixsense/screens/home.dart';
import 'package:aixsense/screens/settings.dart';
import 'package:aixsense/widgets/scaffold_with_nav.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@riverpod
GoRouter router(RouterRef ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>();
  final shellNavigatorKey = GlobalKey<NavigatorState>();

  return GoRouter(
    initialLocation: '/home',
    navigatorKey: rootNavigatorKey,
    routes: [
      ShellRoute(
        navigatorKey: shellNavigatorKey,
        builder: (context, state, child) {
          return ScaffoldWithNestedNavigation(child: child);
        },
        routes: [
          GoRoute(path: '/home', pageBuilder: (context, state) => const NoTransitionPage(child: HomeScreen())),
          GoRoute(path: '/alerts', pageBuilder: (context, state) => const NoTransitionPage(child: AlertsScreen())),
          GoRoute(path: '/history', pageBuilder: (context, state) => const NoTransitionPage(child: HistoryScreen())),
          GoRoute(path: '/settings', pageBuilder: (context, state) => const NoTransitionPage(child: SettingsScreen())),
        ],
      ),
      GoRoute(path: '/connect', builder: (context, state) => const ConnectScreen()),
    ],
  );
}

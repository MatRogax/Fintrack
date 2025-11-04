import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:person_finances/app/modules/Home/presenters/pages/home_page.dart';
import 'package:person_finances/app/widgets/scaffold.dart';

final GoRouter router = GoRouter(
  initialLocation: '/onboarding',
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),

    GoRoute(
      path: '/new-expense',
      builder: (context, state) => const NewExpenseScreen(),
    ),

    ShellRoute(
      builder:
          (BuildContext context, GoRouterState state, Widget child) {
            return GlobalScaffold(child: child);
          },
      routes: <RouteBase>[
        GoRoute(
          path: '/dashboard',
          builder: (BuildContext context, GoRouterState state) {
            return const DashboardScreen();
          },
        ),
        GoRoute(
          path: '/reports',
          builder: (BuildContext context, GoRouterState state) {
            return const ReportsScreen();
          },
        ),
        GoRoute(
          path: '/accounts',
          builder: (BuildContext context, GoRouterState state) {
            return const AccountsScreen();
          },
        ),
        GoRoute(
          path: '/settings',
          builder: (BuildContext context, GoRouterState state) {
            return const SettingsScreen();
          },
        ),
      ],
    ),
  ],
);

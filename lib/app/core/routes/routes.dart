import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:person_finances/app/modules/Home/presenters/pages/home_page.dart';
import 'package:person_finances/app/modules/accounts/presenters/accounts_page.dart';
import 'package:person_finances/app/modules/dashboard/presenters/dashboard_page.dart';
import 'package:person_finances/app/modules/expenses/presenters/expenses_page.dart';
import 'package:person_finances/app/modules/reports/presenters/reports_page.dart';
import 'package:person_finances/app/modules/settings/presenters/settings_page.dart';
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
      builder: (context, state) => const ExpensesScreen(),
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

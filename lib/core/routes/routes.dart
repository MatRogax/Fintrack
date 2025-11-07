import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:person_finances/features/modules/Home/presenters/pages/home_page.dart';
import 'package:person_finances/features/modules/accounts/presenters/accounts_page.dart';
import 'package:person_finances/features/modules/auth/login/presenters/pages/login_page.dart';
import 'package:person_finances/app/services/notification_service.dart';
import 'package:person_finances/features/modules/auth/register/presenters/pages/register_page.dart';
import 'package:person_finances/features/modules/dashboard/presenters/dashboard_page.dart';
import 'package:person_finances/features/modules/expenses/presenters/expenses_page.dart';
import 'package:person_finances/features/modules/reports/presenters/reports_page.dart';
import 'package:person_finances/features/modules/settings/presenters/settings_page.dart';
import 'package:person_finances/app/widgets/scaffold.dart';

final GoRouter router = GoRouter(
  navigatorKey: NotificationService.navigatorKey,
  initialLocation: '/onboarding',
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      name: 'register',
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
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

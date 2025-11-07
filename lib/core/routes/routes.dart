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
import 'package:person_finances/features/onboarding/presenters/screens/onboarding_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final router = GoRouter(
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
      path: '/dashboard',
      builder: (context, state) {
        final user = state.extra as User?;
        return DashboardScreen(user: user);
      },
    ),
  ],
);

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:person_finances/features/modules/splash/presenters/pages/splash_page.dart';
import 'package:person_finances/features/modules/accounts/presenters/accounts_page.dart';
import 'package:person_finances/features/modules/auth/login/presenters/pages/login_page.dart';
import 'package:person_finances/app/services/notification_service.dart';
import 'package:person_finances/features/modules/auth/register/presenters/pages/register_page.dart';
import 'package:person_finances/features/modules/home/presenters/home_page.dart';
import 'package:person_finances/features/modules/expenses/presenters/expenses_page.dart';
import 'package:person_finances/features/modules/reports/presenters/reports_page.dart';
import 'package:person_finances/features/modules/settings/presenters/settings_page.dart';
import 'package:person_finances/app/widgets/scaffold.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:person_finances/features/modules/auth/auth_routes.dart';
import 'package:person_finances/features/modules/home/home_routes.dart';
import 'package:person_finances/features/modules/splash/splash_routes.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  navigatorKey: NotificationService.navigatorKey,
  initialLocation: '/onboarding',
  routes: [
    ...SplashRoutes.routes,
    ...AuthRoutes.routes,
    ...HomeRoutes.routes,
  ],
);

import 'package:go_router/go_router.dart';
import 'package:person_finances/app/services/notification_service.dart';

import 'package:person_finances/features/modules/auth/auth_routes.dart';
import 'package:person_finances/features/modules/home/home_routes.dart';
import 'package:person_finances/features/modules/splash/splash_routes.dart';
import 'package:person_finances/features/modules/loading/loading_screen.dart';

final router = GoRouter(
  navigatorKey: NotificationService.navigatorKey,
  initialLocation: '/onboarding',
  routes: [
    ...SplashRoutes.routes,
    ...AuthRoutes.routes,
    ...HomeRoutes.routes,
    GoRoute(
      path: '/loading',
      builder: (context, state) => const LoginSuccessLoadingScreen(),
    ),
  ],
);

import 'package:go_router/go_router.dart';
import 'package:person_finances/features/modules/splash/presenters/pages/splash_page.dart';

class SplashRoutes {
  static final routes = [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
  ];
}

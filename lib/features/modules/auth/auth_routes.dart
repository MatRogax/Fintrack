import 'package:go_router/go_router.dart';
import 'package:person_finances/features/modules/auth/login/presenters/pages/login_page.dart';
import 'package:person_finances/features/modules/auth/register/presenters/pages/register_page.dart';

class AuthRoutes {
  static final routes = [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      name: 'register',
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
  ];
}

import 'package:go_router/go_router.dart';
import 'package:person_finances/features/modules/home/presenters/home_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeRoutes {
  static final routes = [
    GoRoute(
      path: '/dashboard',
      builder: (context, state) {
        final user = state.extra as User?;
        return DashboardScreen(user: user);
      },
    ),
  ];
}

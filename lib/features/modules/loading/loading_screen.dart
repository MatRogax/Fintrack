import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:person_finances/app/utils/app_colors.dart';

class LoginSuccessLoadingScreen extends StatelessWidget {
  const LoginSuccessLoadingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Future.delayed(5.seconds, () {
      context.go('/dashboard');
    });

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
                  'assets/icons/fintrack.png',
                  width: 200,
                  height: 200,
                )
                .animate()
                .fadeIn(duration: 1.seconds)
                .slideY(begin: 0.1, end: 0, duration: 1.seconds),

            const SizedBox(height: 32),

            const Text(
                  'Bem-vindo(a) de volta!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF003366),
                  ),
                )
                .animate()
                .fadeIn(delay: 1.seconds, duration: 800.ms)
                .slideY(
                  begin: 0.1,
                  end: 0,
                  delay: 1.seconds,
                  duration: 800.ms,
                ),

            const SizedBox(height: 16),
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Color(0xFF003366),
                ),
              ),
            ).animate().fadeIn(delay: 2.seconds, duration: 500.ms),
          ],
        ),
      ),
    );
  }
}

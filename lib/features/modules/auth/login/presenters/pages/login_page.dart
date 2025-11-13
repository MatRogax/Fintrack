import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:person_finances/app/utils/app_colors.dart';
import 'package:person_finances/app/utils/app_font_style.dart';
import 'package:person_finances/features/modules/auth/login/presenters/controllers/login_controller.dart';
import 'package:person_finances/features/modules/auth/login/presenters/widgets/login_form_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final LoginController _controller;

  @override
  void initState() {
    super.initState();
    _controller = GetIt.I.get<LoginController>();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.lightSurface,
          ),
          onPressed: () => context.go('/onboarding'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              "Bem-vindo de volta!",
              type: AppTextStyle.titleLarge,
              color: AppColors.textPrimaryDark,
            ),
            SizedBox(height: size.height * 0.01),
            AppText(
              "Faça login para continuar.",
              type: AppTextStyle.paragraphMedium,
              color: AppColors.textPrimaryDark,
            ),
            SizedBox(height: size.height * 0.04),
            LoginFormWidget(controller: _controller),
            SizedBox(height: size.height * 0.04),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  "Não tem uma conta? ",
                  type: AppTextStyle.paragraphMedium,
                  color: AppColors.textPrimaryDark,
                ),
                GestureDetector(
                  onTap: () => context.go('/register'),
                  child: AppText(
                    "Crie uma",
                    type: AppTextStyle.paragraphMedium,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

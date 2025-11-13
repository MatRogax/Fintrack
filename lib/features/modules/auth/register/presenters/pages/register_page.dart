import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:person_finances/features/modules/auth/register/presenters/controllers/register_controller.dart';
import 'package:person_finances/features/modules/auth/register/presenters/widgets/register_form_widget.dart';
import 'package:person_finances/app/utils/app_colors.dart';
import 'package:person_finances/app/utils/app_font_style.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final RegisterController controller;

  @override
  void initState() {
    super.initState();
    controller = GetIt.I.get<RegisterController>();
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
        title: CircleAvatar(
          backgroundColor: AppColors.darkSurface,
          child: Icon(
            Iconsax.money_send,
            color: AppColors.primaryBlue,
          ),
        ),
        centerTitle: true,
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
              "Crie sua conta",
              type: AppTextStyle.titleLarge,
              color: AppColors.textPrimaryDark,
            ),
            SizedBox(height: size.height * 0.01),
            AppText(
              "Comece a organizar suas finanças.",
              type: AppTextStyle.paragraphMedium,
              color: AppColors.textPrimaryDark,
            ),
            SizedBox(height: size.height * 0.04),
            RegisterFormWidget(controller: controller),
            SizedBox(height: size.height * 0.04),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  "Já tem uma conta? ",
                  type: AppTextStyle.paragraphMedium,
                  color: AppColors.textPrimaryDark,
                ),
                GestureDetector(
                  onTap: () => context.go('/login'),
                  child: AppText(
                    "Faça login",
                    type: AppTextStyle.paragraphMedium,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

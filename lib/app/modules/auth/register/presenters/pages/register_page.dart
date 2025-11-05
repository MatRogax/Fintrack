import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:person_finances/app/modules/auth/register/presenters/widgets/register_form_widget.dart';
import 'package:person_finances/app/utils/app_colors.dart';
import 'package:person_finances/app/utils/app_font_style.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkBackground,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.textPrimaryDark,
          ),
          onPressed: () => context.go('/onboarding'),
        ),
        title: Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: const Color(0xFF0E1A3D),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Iconsax.wallet,
            color: AppColors.primaryBlue,
            size: 28,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.only(
          top: 40,
          left: 20,
          right: 20,
          bottom: 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              AppText(
                "Crie Sua Conta",
                type: AppTextStyle.titleLarge,
                color: AppColors.textHintLight,
              ),
              AppText(
                "comece a organizar suas financas",
                type: AppTextStyle.paragraphMedium,
                color: AppColors.textHintLight,
              ),
              SizedBox(height: size.height * 0.04),
              RegisterFormWidget(),
              SizedBox(height: size.height * 0.04),
              AppText(
                "Já possui uma conta?",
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
        ),
      ),
    );
  }
}

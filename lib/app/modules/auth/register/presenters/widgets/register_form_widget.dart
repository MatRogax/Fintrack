import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:person_finances/app/utils/app_colors.dart';
import 'package:person_finances/app/utils/app_font_style.dart';
import 'package:person_finances/app/widgets/app_textField.dart';

class RegisterFormWidget extends StatefulWidget {
  const RegisterFormWidget({super.key});

  @override
  State<RegisterFormWidget> createState() =>
      _RegisterFormWidgetState();
}

class _RegisterFormWidgetState extends State<RegisterFormWidget> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            "Nome",
            color: AppColors.textHintLight,
            type: AppTextStyle.label,
          ),
          SizedBox(height: size.height * 0.01),
          AppTextField(
            controller: nameController,
            prefixIcon: Iconsax.user,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Por favor, insira seu nome';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          AppText(
            "E-mail",
            color: AppColors.textHintLight,
            type: AppTextStyle.label,
          ),
          SizedBox(height: size.height * 0.01),
          AppTextField(
            controller: emailController,
            prefixIcon: Iconsax.message,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Por favor, insira seu e-mail';
              }
              if (!value.contains('@')) {
                return 'Por favor, insira um e-mail válido';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          AppText(
            "Senha",
            color: AppColors.textHintLight,
            type: AppTextStyle.label,
          ),
          SizedBox(height: size.height * 0.01),
          AppTextField(
            controller: passwordController,
            isPassword: true, // <-- A mágica acontece aqui
            prefixIcon: Iconsax.lock,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Por favor, insira sua senha';
              }
              if (value.length < 6) {
                return 'A senha deve ter pelo menos 6 caracteres';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          AppText(
            "Confirmar Senha",
            color: AppColors.textHintLight,
            type: AppTextStyle.label,
          ),
          SizedBox(height: size.height * 0.01),
          AppTextField(
            controller: confirmPasswordController,
            isPassword: true, // <-- E aqui também
            prefixIcon: Iconsax.lock_1,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Por favor, confirme sua senha';
              }
              if (value != passwordController.text) {
                return 'As senhas não coincidem';
              }
              return null;
            },
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: size.width,
            child: ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {}
              },
              child: const Text('Cadastrar'),
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            child: ElevatedButton(
              onPressed: () => null,
              child: SizedBox(
                width: size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Iconsax.google_1),
                    AppText(
                      "Cadastrar com Google",
                      type: AppTextStyle.label,
                      color: AppColors.textPrimaryDark,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

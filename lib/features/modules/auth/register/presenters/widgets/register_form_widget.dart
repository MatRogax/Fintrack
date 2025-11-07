import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:person_finances/app/services/notification_service.dart';
import 'package:person_finances/app/utils/app_colors.dart';
import 'package:person_finances/app/utils/app_font_style.dart';
import 'package:person_finances/app/widgets/app_textField.dart';
import 'package:person_finances/app/widgets/custom_notification.dart';
import 'package:person_finances/features/modules/auth/register/presenters/controllers/register_controller.dart';

class RegisterFormWidget extends StatefulWidget {
  final RegisterController controller;
  const RegisterFormWidget({super.key, required this.controller});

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

  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.controller.registrationResult.addListener(
      _onRegistrationResult,
    );
  }

  void _onRegistrationResult() {
    final result = widget.controller.registrationResult.value;
    if (result != null) {
      result.fold(
        (failure) {
          NotificationService.showNotification(
            message: failure.message,
            type: NotificationType.error,
          );
        },
        (user) {
          _clearForm();
          NotificationService.showNotification(
            message: 'Usuário cadastrado com sucesso!',
            type: NotificationType.success,
          );
          context.go('/dashboard', extra: user);
        },
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameFocusNode.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    widget.controller.registrationResult.removeListener(
      _onRegistrationResult,
    );
    super.dispose();
  }

  void _clearForm() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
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
            focusNode: nameFocusNode,
            prefixIcon: Iconsax.user,
            hintText: "Digite seu nome completo",
            labelText: "Nome",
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
            focusNode: emailFocusNode,
            prefixIcon: Iconsax.message,
            hintText: "seuemail@exemplo.com",
            labelText: "email",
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
            focusNode: passwordFocusNode,
            isPassword: true,
            prefixIcon: Iconsax.lock,
            hintText: "Crie uma senha segura",
            labelText: "Senha",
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
            focusNode: confirmPasswordFocusNode,
            isPassword: true,
            prefixIcon: Iconsax.lock_1,
            hintText: "Repita sua senha",
            labelText: "Confirmar Senha",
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
            child: ValueListenableBuilder<bool>(
              valueListenable: widget.controller.isLoading,
              builder: (context, isLoading, child) {
                return ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () {
                          if (formKey.currentState!.validate()) {
                            widget.controller.registerUser(
                              name: nameController.text,
                              email: emailController.text,
                              password: passwordController.text,
                            );
                          }
                        },
                  child: isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Text('Cadastrar'),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: Row(
              children: [
                Expanded(
                  child: Divider(color: AppColors.darkSurface),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                  ),
                  child: AppText(
                    "OU",
                    type: AppTextStyle.label,
                    color: AppColors.textPrimaryDark,
                  ),
                ),
                Expanded(
                  child: Divider(color: AppColors.darkSurface),
                ),
              ],
            ),
          ),
          SizedBox(
            width: size.width,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.darkSurface,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/icons/google.png',
                    width: 24,
                    height: 24,
                  ),
                  const SizedBox(width: 8),
                  const Text('Cadastrar com o Google'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

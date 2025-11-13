import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:person_finances/app/services/notification_service.dart';
import 'package:person_finances/app/utils/app_colors.dart';
import 'package:person_finances/app/utils/app_font_style.dart';
import 'package:person_finances/app/widgets/app_textField.dart';
import 'package:person_finances/app/widgets/custom_notification.dart';
import 'package:person_finances/features/modules/auth/login/presenters/controllers/login_controller.dart';

class LoginFormWidget extends StatefulWidget {
  final LoginController controller;
  const LoginFormWidget({super.key, required this.controller});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.controller.loginResult.addListener(_onLoginResult);
  }

  void _onLoginResult() {
    final result = widget.controller.loginResult.value;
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
            message: 'Login realizado com sucesso!',
            type: NotificationType.success,
          );
          context.go('/dashboard', extra: user);
        },
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    widget.controller.loginResult.removeListener(_onLoginResult);
    super.dispose();
  }

  void _clearForm() {
    emailController.clear();
    passwordController.clear();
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
            hintText: "Digite sua senha",
            labelText: "Senha",
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Por favor, insira sua senha';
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
                            widget.controller.loginUser(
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
                      : const Text('Entrar'),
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
              onPressed: () {
                // TODO: Implement Google Sign In
              },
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
                  const Text('Entrar com o Google'),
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

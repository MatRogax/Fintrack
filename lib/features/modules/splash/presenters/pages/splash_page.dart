import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:person_finances/features/modules/splash/presenters/widgets/carousel.dart';
import 'package:person_finances/app/utils/app_colors.dart';
import 'package:person_finances/app/utils/app_font_style.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        color: const Color(0xFF1A1A2E),
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(
                width: size.width,
                child: Padding(
                  padding: EdgeInsets.only(top: size.height * 0.02),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.wallet,
                        color: AppColors.primaryBlue,
                        size: size.width * 0.08,
                      ),
                      SizedBox(width: size.width * 0.04),
                      AppText(
                        "Fintrack",
                        type: AppTextStyle.titleLarge,
                        color: AppColors.textHintLight,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.02),
              Expanded(child: OnboardingCarousel()),
              SizedBox(
                width: size.width * 0.9,
                child: ElevatedButton(
                  onPressed: () => context.go("/register"),
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    backgroundColor: AppColors.primaryBlue,
                  ),
                  child: Text("Get Started"),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

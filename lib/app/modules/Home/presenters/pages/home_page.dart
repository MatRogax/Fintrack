import 'package:flutter/material.dart';
import 'package:person_finances/app/modules/Home/presenters/widgets/carousel.dart';
import 'package:person_finances/app/utils/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Column(
        children: [
          Row(children: [Icon(Icons.wallet), Text("Fintrack")]),
          SizedBox(height: size.height * 0.45),
          Text(""),
          Text(""),
          OnboardingCarousel(),
          ElevatedButton(
            onPressed: () => null,
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              backgroundColor: AppColors.primaryBlue,
            ),

            child: Text("Get Started"),
          ),
        ],
      ),
    );
  }
}

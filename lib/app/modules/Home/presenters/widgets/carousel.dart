import 'package:flutter/material.dart';
import 'package:person_finances/app/modules/Home/presenters/widgets/carousel_item.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingCarousel extends StatefulWidget {
  const OnboardingCarousel({super.key});

  @override
  State<OnboardingCarousel> createState() =>
      _OnboardingCarouselState();
}

class _OnboardingCarouselState extends State<OnboardingCarousel> {
  final _pageController = PageController();
  final List<CarouselItem> _items = [
    CarouselItem(
      icon: Icons.receipt_long,
      title: "Track Your Expenses",
      description: "Easily log all your daily expenses on the go.",
    ),
    CarouselItem(
      icon: Icons.account_balance_wallet,
      title: "Smart Budgeting",
      description:
          "Set custom budgets to stay on top of your finances.",
    ),
    CarouselItem(
      icon: Icons.bar_chart,
      title: "See Your Analytics",
      description:
          "Get detailed insights on where your money is going.",
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return _buildCarouselPage(item);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 60.0),
            child: SmoothPageIndicator(
              controller: _pageController,
              count: _items.length,
              effect: const WormEffect(
                dotColor: Colors.grey,
                activeDotColor: Colors.blueAccent,
                dotHeight: 10,
                dotWidth: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarouselPage(CarouselItem item) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.blue.withValues(alpha: 0.2),
          child: Icon(item.icon, size: 45, color: Colors.blueAccent),
        ),
        const SizedBox(height: 40),
        Text(
          item.title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Text(
            item.description,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}

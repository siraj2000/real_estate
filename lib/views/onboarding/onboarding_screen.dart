import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int index = 0;

  final slides = const [
    (
      'https://images.unsplash.com/photo-1600585154526-990dced4db0d?w=1200',
      'Discover Your Dream Home',
      'Explore thousands of premium listings with immersive galleries.',
    ),
    (
      'https://images.unsplash.com/photo-1600607687644-c7171b42498f?w=1200',
      'Find Nearby Properties',
      'Use map and smart filters to narrow your search quickly.',
    ),
    (
      'https://images.unsplash.com/photo-1600047509807-ba8f99d2cdde?w=1200',
      'Connect With Trusted Agents',
      'Message property owners and schedule visits in a few taps.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: slides.length,
            onPageChanged: (v) => setState(() => index = v),
            itemBuilder: (_, i) {
              final slide = slides[i];
              return CachedNetworkImage(imageUrl: slide.$1, fit: BoxFit.cover);
            },
          ),
          Container(color: Colors.black.withValues(alpha: 0.35)),
          Positioned(
            left: 20,
            right: 20,
            bottom: 30,
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    slides[index].$2,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    slides[index].$3,
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  const SizedBox(height: 14),
                  SmoothPageIndicator(
                    controller: _controller,
                    count: slides.length,
                    effect: const WormEffect(
                      dotColor: Colors.white54,
                      activeDotColor: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: () {
                      if (index == slides.length - 1) {
                        Navigator.pushReplacementNamed(context, AppRoutes.auth);
                      } else {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                        );
                      }
                    },
                    child: Text(
                      index == slides.length - 1 ? 'Get Started' : 'Next Step',
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 52,
            right: 18,
            child: TextButton(
              onPressed: () =>
                  Navigator.pushReplacementNamed(context, AppRoutes.auth),
              child: const Text('Skip', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}

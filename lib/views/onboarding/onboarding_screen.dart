import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../app/routes.dart';
import '../../services/preferences_service.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/l10n.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int index = 0;

  Future<void> _finishOnboarding(BuildContext context) async {
    await PreferencesService.instance.setOnboardingComplete();
    if (!context.mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.auth);
  }

  final slideImages = const [
    'https://images.unsplash.com/photo-1600585154526-990dced4db0d?w=1200',
    'https://images.unsplash.com/photo-1600607687644-c7171b42498f?w=1200',
    'https://images.unsplash.com/photo-1600047509807-ba8f99d2cdde?w=1200',
  ];

  @override
  Widget build(BuildContext context) {
    final slides = [
      (
        slideImages[0],
        context.l10n.onboardingTitle1,
        context.l10n.onboardingBody1,
      ),
      (
        slideImages[1],
        context.l10n.onboardingTitle2,
        context.l10n.onboardingBody2,
      ),
      (
        slideImages[2],
        context.l10n.onboardingTitle3,
        context.l10n.onboardingBody3,
      ),
    ];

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
                color: Colors.black.withValues(alpha: 0.42),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.white24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.45),
                    blurRadius: 28,
                    offset: const Offset(0, 14),
                  ),
                ],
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
                        _finishOnboarding(context);
                      } else {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                        );
                      }
                    },
                    child: Text(
                      index == slides.length - 1
                          ? context.l10n.getStarted
                          : context.l10n.nextStep,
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
              onPressed: () => _finishOnboarding(context),
              child: Text(
                context.l10n.skip,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

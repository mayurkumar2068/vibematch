import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/data/mock_data.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/core/widgets/gradient_button.dart';
import 'package:vibematch/feature/onboarding/controller/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: controller.skip,
                    child: const Text('Skip', style: TextStyle(color: AppColors.mutedForeground, fontSize: 16)),
                  ),
                  Obx(() => Row(
                        children: List.generate(MockData.onboardingSlides.length, (i) {
                          final active = i == controller.currentSlide.value;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.only(left: 6),
                            height: 6,
                            width: active ? 32 : 6,
                            decoration: BoxDecoration(
                              color: active ? AppColors.primary : AppColors.border,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          );
                        }),
                      )),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                final slide = MockData.onboardingSlides[controller.currentSlide.value];
                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Column(
                    key: ValueKey(controller.currentSlide.value),
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: slide.gradient),
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: slide.gradient),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Icon(slide.icon, size: 64, color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 48),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(slide.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: AppColors.foreground)),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(slide.description, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, height: 1.5, color: AppColors.mutedForeground)),
                      ),
                    ],
                  ),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.all(32),
              child: Obx(() => Row(
                    children: [
                      AnimatedOpacity(
                        opacity: controller.currentSlide.value == 0 ? 0 : 1,
                        duration: const Duration(milliseconds: 200),
                        child: IconButton(
                          onPressed: controller.currentSlide.value == 0 ? null : controller.prev,
                          style: IconButton.styleFrom(side: const BorderSide(color: AppColors.border), shape: const CircleBorder()),
                          icon: const Icon(Icons.chevron_left),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GradientButton(
                          label: controller.isLast ? 'Get Started' : 'Continue',
                          icon: const Icon(Icons.chevron_right, color: Colors.white, size: 22),
                          onPressed: controller.next,
                        ),
                      ),
                    ],
                  )),
            ),
          ],
        ),
      ),
    );
  }
}

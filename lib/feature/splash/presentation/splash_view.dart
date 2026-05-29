import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/feature/splash/controller/splash_controller.dart';
import 'package:vibematch/feature/splash/presentation/widgets/splash_gradient_background.dart';
import 'package:vibematch/feature/splash/presentation/widgets/splash_loading_dots.dart';
import 'package:vibematch/feature/splash/presentation/widgets/splash_logo_card.dart';
import 'package:vibematch/feature/splash/presentation/widgets/splash_orbs.dart';
import 'package:vibematch/feature/splash/presentation/widgets/splash_title_section.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          SplashGradientBackground(),
          SplashOrbs(),
          SafeArea(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SplashLogoCard(),
                  SizedBox(height: 24),
                  SplashTitleSection(),
                  SizedBox(height: 16),
                  SplashLoadingDots(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:vibematch/core/theme/app_colors.dart';

class SplashGradientBackground extends StatelessWidget {
  const SplashGradientBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.secondary,
            AppColors.accent,
          ],
        ),
      ),
    );
  }
}

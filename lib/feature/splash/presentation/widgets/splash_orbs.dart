import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:vibematch/core/theme/app_colors.dart';

class SplashOrbs extends StatefulWidget {
  const SplashOrbs({super.key});

  @override
  State<SplashOrbs> createState() => _SplashOrbsState();
}

class _SplashOrbsState extends State<SplashOrbs> with TickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controller.value);
        return Stack(
          children: [
            Positioned(
              top: -80,
              left: -80,
              child: _Orb(
                size: 384,
                color: AppColors.primary.withValues(alpha: 0.15 + t * 0.1),
                scale: 1 + t * 0.2,
              ),
            ),
            Positioned(
              bottom: -80,
              right: -80,
              child: _Orb(
                size: 384,
                color: AppColors.secondary.withValues(alpha: 0.25 - t * 0.1),
                scale: 1.2 - t * 0.2,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({
    required this.size,
    required this.color,
    required this.scale,
  });

  final double size;
  final Color color;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: ImageFiltered(
        imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
        ),
      ),
    );
  }
}

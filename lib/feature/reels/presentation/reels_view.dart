import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/theme/app_colors.dart';

class ReelsView extends StatelessWidget {
  const ReelsView({super.key});

  static const _reels = [
    (user: 'Emma', likes: '12.4K', comments: '342', desc: 'Living my best life ✨ #travel #adventure', music: 'Summer Vibes - Artist'),
    (user: 'Sophia', likes: '8.2K', comments: '156', desc: 'Fitness journey day 30! 💪', music: 'Workout Mix 2024'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: _reels.length,
        itemBuilder: (context, index) {
          final reel = _reels[index];
          return Stack(
            fit: StackFit.expand,
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.4), AppColors.secondary.withValues(alpha: 0.4), AppColors.accent.withValues(alpha: 0.4)]),
                ),
                child: const Center(child: Text('🎬', style: TextStyle(fontSize: 96))),
              ),
              Positioned(
                top: 48,
                left: 16,
                child: IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back, color: Colors.white)),
              ),
              Positioned(
                right: 16,
                bottom: 120,
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () => Get.toNamed('${AppRoutes.profile}/${index + 1}'),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.4), AppColors.secondary.withValues(alpha: 0.4)]),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Center(child: Text('💝', style: TextStyle(fontSize: 24))),
                          ),
                          Positioned(
                            bottom: -8,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Container(
                                width: 24,
                                height: 24,
                                decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
                                child: const Icon(Icons.add, color: Colors.white, size: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    _ReelAction(icon: Icons.favorite, label: reel.likes),
                    _ReelAction(icon: Icons.chat_bubble_outline, label: reel.comments),
                    _ReelAction(icon: Icons.share, label: ''),
                    _ReelAction(icon: Icons.bookmark_border, label: ''),
                    const SizedBox(height: 16),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.music_note, color: Colors.white, size: 22),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 16,
                right: 80,
                bottom: 32,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('@${reel.user}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 8),
                    Text(reel.desc, style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 14)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.music_note, color: Colors.white70, size: 16),
                        const SizedBox(width: 8),
                        Text(reel.music, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ReelAction extends StatelessWidget {
  const _ReelAction({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: Colors.white10, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          if (label.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
          ],
        ],
      ),
    );
  }
}

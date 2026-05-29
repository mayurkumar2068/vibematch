import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/data/mock_data.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/feature/swipe/controller/swipe_controller.dart';

class SwipeView extends GetView<SwipeController> {
  const SwipeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Obx(() {
          final profile = controller.currentProfile;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back)),
                    const Text('Discover', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    IconButton(
                      onPressed: () => Get.toNamed(AppRoutes.aiAssistant),
                      style: IconButton.styleFrom(backgroundColor: AppColors.primary.withValues(alpha: 0.1)),
                      icon: const Icon(Icons.bolt, color: AppColors.primary),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                  child: _SwipeCard(
                    profile: profile,
                    onProfile: () => Get.toNamed('${AppRoutes.profile}/${profile.id}'),
                    onCompatibility: () => Get.toNamed('${AppRoutes.compatibility}/${profile.id}'),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ActionBtn(icon: Icons.close, color: AppColors.destructive, onTap: controller.swipe),
                    const SizedBox(width: 24),
                    GestureDetector(
                      onTap: () => Get.toNamed('${AppRoutes.compatibility}/${profile.id}'),
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
                        child: const Icon(Icons.auto_awesome, color: Colors.white, size: 32),
                      ),
                    ),
                    const SizedBox(width: 24),
                    _ActionBtn(icon: Icons.favorite, color: AppColors.secondary, onTap: controller.swipe),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _SwipeCard extends StatelessWidget {
  const _SwipeCard({
    required this.profile,
    required this.onProfile,
    required this.onCompatibility,
  });

  final MatchProfile profile;
  final VoidCallback onProfile;
  final VoidCallback onCompatibility;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(24),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary.withValues(alpha: 0.2),
                        AppColors.secondary.withValues(alpha: 0.2),
                        AppColors.accent.withValues(alpha: 0.2),
                      ],
                    ),
                  ),
                  child: const Center(child: Text('💝', style: TextStyle(fontSize: 72))),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.card.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, color: AppColors.accent, size: 16),
                        const SizedBox(width: 4),
                        Text('${profile.compatibility}%', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: IconButton(
                    onPressed: onProfile,
                    visualDensity: VisualDensity.compact,
                    style: IconButton.styleFrom(backgroundColor: AppColors.card.withValues(alpha: 0.95)),
                    icon: const Icon(Icons.info_outline, size: 22),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${profile.name}, ${profile.age}',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 14, color: AppColors.mutedForeground),
                    Expanded(
                      child: Text(
                        '${profile.distance} away',
                        style: const TextStyle(fontSize: 12, color: AppColors.mutedForeground),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  profile.bio,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: AppColors.mutedForeground),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: profile.interests
                      .map(
                        (i) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.muted,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(i, style: const TextStyle(fontSize: 10)),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onCompatibility,
                    icon: const Icon(Icons.auto_awesome, color: AppColors.primary, size: 16),
                    label: const Text(
                      'View AI Compatibility',
                      style: TextStyle(color: AppColors.primary, fontSize: 12),
                      overflow: TextOverflow.ellipsis,
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                      side: BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      minimumSize: const Size(0, 40),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  const _ActionBtn({required this.icon, required this.color, required this.onTap});
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(32),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border, width: 2),
        ),
        child: Icon(icon, color: color, size: 28),
      ),
    );
  }
}

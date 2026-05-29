import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/core/widgets/gradient_button.dart';

class UserProfileView extends StatelessWidget {
  const UserProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = Get.parameters['userId'] ?? '1';
    final isOwnProfile = userId == 'me';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.card.withValues(alpha: 0.9),
            leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: Get.back),
            actions: [
              if (!isOwnProfile) IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
              IconButton(onPressed: () => Get.toNamed(AppRoutes.settings), icon: const Icon(Icons.more_vert)),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8),
                    itemCount: 6,
                    itemBuilder: (context, i) {
                      return Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.2), AppColors.secondary.withValues(alpha: 0.2), AppColors.accent.withValues(alpha: 0.2)]),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Stack(
                          children: [
                            Center(child: Text('💝', style: TextStyle(fontSize: i == 0 ? 48 : 28))),
                            if (i == 0)
                              Positioned(
                                top: 8,
                                right: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.star, color: Colors.white, size: 12),
                                      SizedBox(width: 4),
                                      Text('Verified', style: TextStyle(color: Colors.white, fontSize: 10)),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(isOwnProfile ? 'You, 26' : 'Emma, 26', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            const Row(children: [Icon(Icons.location_on_outlined, size: 18, color: AppColors.mutedForeground), SizedBox(width: 4), Text('San Francisco, CA')]),
                            const Text('2 km away', style: TextStyle(color: AppColors.mutedForeground, fontSize: 13)),
                          ],
                        ),
                      ),
                      if (!isOwnProfile)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.1), AppColors.secondary.withValues(alpha: 0.1)]),
                            border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.auto_awesome, color: AppColors.primary, size: 18),
                              SizedBox(width: 4),
                              Text('95% Match', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Adventure seeker and coffee enthusiast ☕ | Love capturing moments through my lens 📸 | Always up for spontaneous trips ✈️',
                    style: TextStyle(height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  _DetailRow(icon: Icons.work_outline, text: 'Product Designer'),
                  _DetailRow(icon: Icons.school_outlined, text: 'Stanford University'),
                  const SizedBox(height: 24),
                  const Text('Interests', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: ['Travel', 'Photography', 'Hiking', 'Coffee', 'Art', 'Music'].map((i) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(color: AppColors.muted, borderRadius: BorderRadius.circular(20)),
                      child: Text(i),
                    )).toList(),
                  ),
                  const SizedBox(height: 32),
                  if (!isOwnProfile)
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.close),
                            label: const Text('Pass'),
                            style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GradientButton(
                            label: 'Like',
                            expand: false,
                            icon: const Icon(Icons.favorite, color: Colors.white, size: 20),
                            onPressed: () => Get.toNamed('${AppRoutes.chat}/1'),
                          ),
                        ),
                      ],
                    )
                  else
                    GradientButton(
                      label: 'Edit Profile',
                      onPressed: () => Get.toNamed(AppRoutes.profileSetup),
                    ),
                  if (!isOwnProfile) ...[
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => Get.toNamed('${AppRoutes.compatibility}/$userId'),
                        icon: const Icon(Icons.auto_awesome, color: AppColors.primary),
                        label: const Text('View AI Compatibility', style: TextStyle(color: AppColors.primary)),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: AppColors.primary.withValues(alpha: 0.05),
                          side: BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: AppColors.mutedForeground, size: 22),
          const SizedBox(width: 12),
          Text(text),
        ],
      ),
    );
  }
}

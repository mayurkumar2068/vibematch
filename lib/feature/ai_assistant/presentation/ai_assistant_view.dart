import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/feature/ai_assistant/controller/ai_assistant_controller.dart';

class AiAssistantView extends GetView<AiAssistantController> {
  const AiAssistantView({super.key});

  static const _features = [
    (icon: Icons.chat_bubble_outline, title: 'Conversation Help', desc: 'Get smart reply suggestions'),
    (icon: Icons.favorite_border, title: 'Flirting Tips', desc: 'Learn how to make a great impression'),
    (icon: Icons.lightbulb_outline, title: 'Date Ideas', desc: 'Personalized date suggestions'),
    (icon: Icons.trending_up, title: 'Profile Optimization', desc: 'Improve your profile score'),
  ];

  static const _suggestions = [
    (cat: 'Pickup Lines', text: "I noticed you love photography. What's your favorite subject to capture?"),
    (cat: 'Conversation Starters', text: "Your travel photos are incredible! Where's your dream destination?"),
    (cat: 'Date Ideas', text: 'Based on your interests, try: Coffee at the art museum cafe'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
              decoration: const BoxDecoration(gradient: AppColors.brandGradient),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back, color: Colors.white)),
                  Row(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
                        child: const Icon(Icons.auto_awesome, color: Colors.white, size: 32),
                      ),
                      const SizedBox(width: 16),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('AI Assistant', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                          Text('Your personal dating coach', style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 0.9),
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final f = _features[i];
                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: AppColors.card, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(24)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
                          child: Icon(f.icon, color: Colors.white, size: 28),
                        ),
                        const SizedBox(height: 12),
                        Text(f.title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(f.desc, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: AppColors.mutedForeground)),
                      ],
                    ),
                  );
                },
                childCount: _features.length,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: AppColors.muted, borderRadius: BorderRadius.circular(16)),
                child: Obx(() => Row(
                      children: [
                        Expanded(child: _TabBtn(label: 'Smart Suggestions', active: controller.activeTab.value == 0, onTap: () => controller.selectTab(0))),
                        Expanded(child: _TabBtn(label: 'Dating Tips', active: controller.activeTab.value == 1, onTap: () => controller.selectTab(1))),
                      ],
                    )),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: Obx(() {
              final isTips = controller.activeTab.value == 1;
              final count = isTips ? 3 : _suggestions.length;
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    if (isTips) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: AppColors.card, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(16)),
                        child: Text('Tip ${i + 1}: Be authentic and show genuine interest in their profile.'),
                      );
                    }
                    final s = _suggestions[i];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: AppColors.card, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.cat, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                          const SizedBox(height: 8),
                          Text(s.text),
                        ],
                      ),
                    );
                  },
                  childCount: count,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _TabBtn extends StatelessWidget {
  const _TabBtn({required this.label, required this.active, required this.onTap});
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: active ? AppColors.card : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          boxShadow: active ? [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4)] : null,
        ),
        child: Text(label, textAlign: TextAlign.center, style: TextStyle(fontWeight: active ? FontWeight.w600 : FontWeight.normal, color: active ? AppColors.foreground : AppColors.mutedForeground)),
      ),
    );
  }
}

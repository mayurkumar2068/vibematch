import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/core/widgets/gradient_button.dart';
import 'package:vibematch/feature/premium/controller/premium_controller.dart';

class PremiumView extends GetView<PremiumController> {
  const PremiumView({super.key});

  static const _features = [
    (icon: Icons.favorite, title: 'Unlimited Likes', desc: 'Like as many profiles as you want'),
    (icon: Icons.visibility, title: 'See Who Likes You', desc: 'Know who liked your profile instantly'),
    (icon: Icons.bolt, title: 'Profile Boost', desc: 'Get 10x more visibility'),
    (icon: Icons.trending_up, title: 'Advanced AI Matching', desc: 'Priority AI compatibility analysis'),
    (icon: Icons.chat_bubble_outline, title: 'Priority Messages', desc: 'Your messages appear first'),
    (icon: Icons.auto_awesome, title: 'Exclusive Badges', desc: 'Stand out with premium badges'),
  ];

  static const _plans = [
    (duration: '1 Month', price: '\$19.99', perMonth: '\$19.99/mo', popular: false, save: null),
    (duration: '3 Months', price: '\$39.99', perMonth: '\$13.33/mo', popular: true, save: '33% OFF'),
    (duration: '6 Months', price: '\$59.99', perMonth: '\$9.99/mo', popular: false, save: '50% OFF'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 48, 16, 32),
              decoration: const BoxDecoration(gradient: AppColors.brandGradient),
              child: Column(
                children: [
                  Align(alignment: Alignment.centerLeft, child: IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back, color: Colors.white))),
                  Container(
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
                    child: const Icon(Icons.workspace_premium, color: Colors.white, size: 40),
                  ),
                  const SizedBox(height: 16),
                  const Text('VibeMatch Premium', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  const Text('Unlock the full potential of AI dating', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const Text('Premium Features', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                  children: _features.map((f) => Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.card, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)),
                          child: Icon(f.icon, color: Colors.white, size: 22),
                        ),
                        const SizedBox(height: 12),
                        Text(f.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        Text(f.desc, style: const TextStyle(fontSize: 11, color: AppColors.mutedForeground)),
                      ],
                    ),
                  )).toList(),
                ),
                const SizedBox(height: 32),
                const Text('Choose Your Plan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                Obx(() => Column(
                      children: List.generate(_plans.length, (i) {
                        final plan = _plans[i];
                        final selected = controller.selectedPlan.value == i;
                        return GestureDetector(
                          onTap: () => controller.selectPlan(i),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: selected ? AppColors.primary.withValues(alpha: 0.05) : AppColors.card,
                              border: Border.all(color: selected ? AppColors.primary : AppColors.border, width: 2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                if (plan.popular)
                                  Positioned(
                                    top: -28,
                                    left: 0,
                                    right: 0,
                                    child: Center(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                                        decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)),
                                        child: const Text('Most Popular', style: TextStyle(color: Colors.white, fontSize: 12)),
                                      ),
                                    ),
                                  ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(plan.duration, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                                        Text(plan.perMonth, style: const TextStyle(color: AppColors.mutedForeground, fontSize: 13)),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(plan.price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                                        if (plan.save != null) Text(plan.save!, style: const TextStyle(color: AppColors.secondary, fontSize: 12, fontWeight: FontWeight.w600)),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    )),
                const SizedBox(height: 24),
                GradientButton(label: 'Subscribe Now', onPressed: Get.back),
                const SizedBox(height: 16),
                const Text('Cancel anytime. Terms apply.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: AppColors.mutedForeground)),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

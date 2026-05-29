import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/data/mock_data.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/core/widgets/gradient_button.dart';

class CompatibilityView extends StatelessWidget {
  const CompatibilityView({super.key});

  @override
  Widget build(BuildContext context) {
    const overall = 95;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.card.withValues(alpha: 0.9),
            leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: Get.back),
            title: const Text('AI Compatibility'),
            centerTitle: true,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.2), AppColors.secondary.withValues(alpha: 0.2)]),
                          shape: BoxShape.circle,
                        ),
                        child: const Center(child: Text('💝', style: TextStyle(fontSize: 36))),
                      ),
                      const SizedBox(width: 16),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Emma, 26', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          Text('2 km away', style: TextStyle(color: AppColors.mutedForeground)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(gradient: AppColors.brandGradient, borderRadius: BorderRadius.circular(24)),
                    child: const Column(
                      children: [
                        Icon(Icons.auto_awesome, color: Colors.white, size: 48),
                        SizedBox(height: 16),
                        Text('$overall%', style: TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: Colors.white)),
                        Text('Overall Match Score', style: TextStyle(fontSize: 20, color: Colors.white)),
                        SizedBox(height: 4),
                        Text('Exceptionally Compatible', style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Row(children: [Icon(Icons.trending_up, color: AppColors.primary), SizedBox(width: 8), Text('Compatibility Breakdown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600))]),
                  const SizedBox(height: 16),
                  ...MockData.compatibilityBreakdown.entries.map((e) => _BreakdownItem(label: e.key, value: e.value)),
                  const SizedBox(height: 32),
                  const Row(children: [Icon(Icons.lightbulb_outline, color: AppColors.primary), SizedBox(width: 8), Text('AI Insights', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600))]),
                  const SizedBox(height: 16),
                  ...MockData.aiInsights.map((insight) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.card, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(16)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.auto_awesome, color: AppColors.primary, size: 20),
                        const SizedBox(width: 12),
                        Expanded(child: Text(insight)),
                      ],
                    ),
                  )),
                  const SizedBox(height: 24),
                  const Text('Conversation Starters', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  ...MockData.conversationStarters.map((s) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.05), border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)), borderRadius: BorderRadius.circular(16)),
                    child: Text(s),
                  )),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.close), label: const Text('Pass'))),
                      const SizedBox(width: 12),
                      Expanded(child: GradientButton(label: 'Like', expand: false, onPressed: () => Get.toNamed('${AppRoutes.chat}/1'))),
                    ],
                  ),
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

class _BreakdownItem extends StatelessWidget {
  const _BreakdownItem({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.card, border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label[0].toUpperCase() + label.substring(1), style: const TextStyle(fontWeight: FontWeight.w500)),
              Text('$value%', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(value: value / 100, minHeight: 8, backgroundColor: AppColors.muted, valueColor: const AlwaysStoppedAnimation(AppColors.primary)),
          ),
        ],
      ),
    );
  }
}

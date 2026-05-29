import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/constants/app_strings.dart';
import 'package:vibematch/core/data/mock_data.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/core/widgets/gradient_button.dart';
import 'package:vibematch/feature/profile_setup/controller/profile_setup_controller.dart';

class ProfileSetupView extends GetView<ProfileSetupController> {
  const ProfileSetupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Obx(() => Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
                                child: const Icon(Icons.auto_awesome, color: Colors.white, size: 24),
                              ),
                              const SizedBox(width: 12),
                              const Text(AppStrings.appName, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
                            ],
                          ),
                          Text('Step ${controller.step.value} of 3', style: const TextStyle(color: AppColors.mutedForeground)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: controller.step.value / 3,
                          minHeight: 8,
                          backgroundColor: AppColors.muted,
                          valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                        ),
                      ),
                    ],
                  )),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Obx(() => _buildStep()),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(32),
              child: Obx(() => GradientButton(
                    label: controller.step.value == 3 ? 'Complete Setup' : 'Continue',
                    enabled: controller.canContinue,
                    onPressed: controller.canContinue ? controller.continueSetup : null,
                  )),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep() {
    if (controller.step.value == 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Add your photos', style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Add at least 2 photos to continue', style: TextStyle(color: AppColors.mutedForeground)),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 12, mainAxisSpacing: 12),
            itemCount: 6,
            itemBuilder: (context, index) {
              if (index < controller.photos.length) {
                return Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.2), AppColors.secondary.withValues(alpha: 0.2)]),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(child: Text('📷', style: TextStyle(fontSize: 32))),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: GestureDetector(
                        onTap: () => controller.removePhoto(index),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
                          child: const Icon(Icons.close, color: Colors.white, size: 16),
                        ),
                      ),
                    ),
                  ],
                );
              }
              return GestureDetector(
                onTap: index == controller.photos.length && controller.photos.length < 6 ? controller.addPhoto : null,
                child: Container(
                  decoration: BoxDecoration(border: Border.all(color: AppColors.border, width: 2), borderRadius: BorderRadius.circular(16)),
                  child: index == controller.photos.length ? const Icon(Icons.add, color: AppColors.mutedForeground, size: 32) : null,
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.1),
              border: Border.all(color: AppColors.accent.withValues(alpha: 0.2)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.camera_alt_outlined, color: AppColors.accent),
                SizedBox(width: 12),
                Expanded(child: Text('Upload high-quality photos showing your face clearly.', style: TextStyle(fontSize: 14, color: AppColors.accent))),
              ],
            ),
          ),
        ],
      );
    }
    if (controller.step.value == 2) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Your interests', style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Select at least 5 interests (${controller.selectedInterests.length}/10)', style: const TextStyle(color: AppColors.mutedForeground)),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: MockData.interests.map((interest) {
              final selected = controller.selectedInterests.contains(interest);
              return GestureDetector(
                onTap: () => controller.toggleInterest(interest),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: selected ? AppColors.primaryGradient : null,
                    color: selected ? null : AppColors.card,
                    border: Border.all(color: selected ? Colors.transparent : AppColors.border, width: 2),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(interest, style: TextStyle(color: selected ? Colors.white : AppColors.foreground, fontWeight: FontWeight.w500)),
                ),
              );
            }).toList(),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('About you', style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Write a bio to stand out', style: TextStyle(color: AppColors.mutedForeground)),
        const SizedBox(height: 24),
        const Text('Bio', style: TextStyle(fontSize: 14, color: AppColors.mutedForeground)),
        const SizedBox(height: 8),
        TextField(
          controller: controller.bioController,
          maxLines: 6,
          maxLength: 500,
          decoration: InputDecoration(
            hintText: 'Tell others about yourself...',
            filled: true,
            fillColor: AppColors.card,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.border)),
          ),
        ),
        const SizedBox(height: 16),
        _dropdownField('Relationship Goal', const ['Long-term relationship', 'Short-term relationship', 'Friendship', 'Not sure yet']),
        const SizedBox(height: 16),
        _textField('Education', 'e.g., Bachelor\'s in Computer Science'),
        const SizedBox(height: 16),
        _textField('Profession', 'e.g., Software Engineer'),
      ],
    );
  }

  Widget _dropdownField(String label, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: AppColors.mutedForeground)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: options.first,
          items: options.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
          onChanged: (_) {},
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.card,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.border)),
          ),
        ),
      ],
    );
  }

  Widget _textField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: AppColors.mutedForeground)),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: AppColors.card,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.border)),
          ),
        ),
      ],
    );
  }
}

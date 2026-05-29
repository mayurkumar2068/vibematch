import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/core/widgets/app_logo_header.dart';
import 'package:vibematch/core/widgets/gradient_button.dart';
import 'package:vibematch/feature/auth/controller/email_verification_controller.dart';

class EmailVerificationView extends GetView<EmailVerificationController> {
  const EmailVerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            AppLogoHeader(showBack: true, onBack: controller.backToSignup),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary.withValues(alpha: 0.1),
                            AppColors.secondary.withValues(alpha: 0.1),
                          ],
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.mark_email_read_outlined, size: 40, color: AppColors.primary),
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'Verify your email',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.foreground),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'We sent a verification link to',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.mutedForeground),
                    ),
                    const SizedBox(height: 8),
                    Obx(
                      () => Text(
                        controller.email,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.foreground,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Open the link in your inbox, then return here and tap the button below.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.mutedForeground, height: 1.4),
                    ),
                    const SizedBox(height: 40),
                    Obx(
                      () => GradientButton(
                        label: controller.isLoading.value ? 'Checking...' : "I've verified my email",
                        enabled: !controller.isLoading.value,
                        onPressed: controller.checkVerification,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Obx(
                      () => TextButton(
                        onPressed: controller.isResending.value ? null : controller.resendVerificationLink,
                        child: Text(
                          controller.isResending.value ? 'Sending...' : 'Resend verification email',
                          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

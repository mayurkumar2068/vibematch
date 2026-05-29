import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/core/widgets/app_logo_header.dart';
import 'package:vibematch/core/widgets/app_text_field.dart';
import 'package:vibematch/core/widgets/gradient_button.dart';
import 'package:vibematch/feature/auth/controller/forgot_password_controller.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            AppLogoHeader(showBack: true, onBack: Get.back),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Obx(() => Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (!controller.sent.value) ...[
                          const Text('Forgot Password?', style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: AppColors.foreground)),
                          const SizedBox(height: 12),
                          const Text('No worries! Enter your email and we\'ll send you reset instructions', style: TextStyle(color: AppColors.mutedForeground, height: 1.5)),
                          const SizedBox(height: 32),
                          AppTextField(label: 'Email', controller: controller.emailController, hint: 'Enter your email', icon: Icons.mail_outline, keyboardType: TextInputType.emailAddress),
                          const SizedBox(height: 24),
                          GradientButton(label: 'Send Reset Link', onPressed: controller.sendResetLink),
                        ] else ...[
                          Container(
                            width: 80,
                            height: 80,
                            margin: const EdgeInsets.only(bottom: 32),
                            decoration: BoxDecoration(gradient: LinearGradient(colors: [AppColors.primary.withValues(alpha: 0.1), AppColors.secondary.withValues(alpha: 0.1)]), shape: BoxShape.circle),
                            child: const Icon(Icons.mail_outline, size: 40, color: AppColors.primary),
                          ),
                          const Text('Check your email', textAlign: TextAlign.center, style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: AppColors.foreground)),
                          const SizedBox(height: 12),
                          Text('We\'ve sent password reset instructions to\n${controller.emailController.text.isEmpty ? 'your@email.com' : controller.emailController.text}', textAlign: TextAlign.center, style: const TextStyle(color: AppColors.mutedForeground, height: 1.5)),
                          const SizedBox(height: 32),
                          GradientButton(label: 'Back to Login', onPressed: controller.backToLogin),
                          const SizedBox(height: 24),
                          TextButton(onPressed: controller.tryAgain, child: const Text('Didn\'t receive email? Try again')),
                        ],
                      ],
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

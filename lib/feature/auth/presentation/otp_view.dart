import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/core/widgets/app_logo_header.dart';
import 'package:vibematch/core/widgets/gradient_button.dart';
import 'package:vibematch/feature/auth/controller/otp_controller.dart';

class OtpView extends GetView<OtpController> {
  const OtpView({super.key});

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
                      child: const Icon(Icons.mail_outline, size: 40, color: AppColors.primary),
                    ),
                    const SizedBox(height: 32),
                    const Text('Check your email', style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: AppColors.foreground)),
                    const SizedBox(height: 12),
                    const Text('We sent a verification code to', style: TextStyle(color: AppColors.mutedForeground)),
                    const Text('your@email.com', style: TextStyle(color: AppColors.foreground, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(6, (i) {
                        return Container(
                          width: 48,
                          height: 52,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          child: TextField(
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            maxLength: 1,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            onChanged: (v) => controller.updateDigit(i, v),
                            decoration: InputDecoration(
                              counterText: '',
                              filled: true,
                              fillColor: AppColors.card,
                              contentPadding: EdgeInsets.zero,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(color: AppColors.border, width: 2),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(color: AppColors.primary, width: 2),
                              ),
                            ),
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 32),
                    Obx(
                      () => GradientButton(
                        label: 'Verify Email',
                        enabled: controller.isComplete.value,
                        onPressed: controller.isComplete.value ? controller.verify : null,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextButton(
                      onPressed: () {},
                      child: const Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: "Didn't receive code? ", style: TextStyle(color: AppColors.mutedForeground)),
                            TextSpan(text: 'Resend', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                          ],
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

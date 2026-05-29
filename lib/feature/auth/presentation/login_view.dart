import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/core/widgets/app_logo_header.dart';
import 'package:vibematch/core/widgets/app_text_field.dart';
import 'package:vibematch/core/widgets/gradient_button.dart';
import 'package:vibematch/feature/auth/controller/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AppLogoHeader(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Welcome back', style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: AppColors.foreground)),
                    const SizedBox(height: 8),
                    const Text('Sign in to continue your journey', style: TextStyle(fontSize: 16, color: AppColors.mutedForeground)),
                    const SizedBox(height: 32),
                    AppTextField(label: 'Email', controller: controller.emailController, hint: 'Enter your email', icon: Icons.mail_outline, keyboardType: TextInputType.emailAddress),
                    const SizedBox(height: 20),
                    Obx(() => AppTextField(
                          label: 'Password',
                          controller: controller.passwordController,
                          hint: 'Enter your password',
                          icon: Icons.lock_outline,
                          obscureText: !controller.showPassword.value,
                          suffix: IconButton(
                            icon: Icon(controller.showPassword.value ? Icons.visibility_off : Icons.visibility, color: AppColors.mutedForeground),
                            onPressed: controller.togglePassword,
                          ),
                        )),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(onPressed: () => Get.toNamed(AppRoutes.forgotPassword), child: const Text('Forgot password?')),
                    ),
                    const SizedBox(height: 8),
                    GradientButton(label: 'Sign In', onPressed: controller.signIn),
                    const SizedBox(height: 32),
                    const Row(
                      children: [
                        Expanded(child: Divider(color: AppColors.border)),
                        Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Or continue with', style: TextStyle(color: AppColors.mutedForeground))),
                        Expanded(child: Divider(color: AppColors.border)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(child: _SocialButton(label: 'Google', icon: Icons.g_mobiledata, onTap: controller.signIn)),
                        const SizedBox(width: 16),
                        Expanded(child: _SocialButton(label: 'Apple', icon: Icons.apple, onTap: controller.signIn)),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Center(
                      child: TextButton(
                        onPressed: () => Get.toNamed(AppRoutes.signup),
                        child: const Text.rich(TextSpan(style: TextStyle(color: AppColors.mutedForeground), children: [
                          TextSpan(text: "Don't have an account? "),
                          TextSpan(text: 'Sign up', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                        ])),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.label, required this.icon, required this.onTap});
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 28),
      label: Text(label),
      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), side: const BorderSide(color: AppColors.border), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/core/theme/app_colors.dart';
import 'package:vibematch/core/widgets/app_logo_header.dart';
import 'package:vibematch/core/widgets/gradient_button.dart';
import 'package:vibematch/feature/auth/controller/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const AppLogoHeader(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Create Account',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: AppColors.foreground,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Sign up with email and password',
                        style: TextStyle(color: AppColors.mutedForeground),
                      ),
                      const SizedBox(height: 32),
                      _ValidatedField(
                        label: 'Full Name',
                        controller: controller.nameController,
                        hint: 'Enter your name',
                        icon: Icons.person_outline,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return 'Name is required';
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      _ValidatedField(
                        label: 'Email',
                        controller: controller.emailController,
                        hint: 'Enter your email',
                        icon: Icons.mail_outline,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return 'Email is required';
                          if (!GetUtils.isEmail(v.trim())) return 'Enter a valid email';
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      _ValidatedField(
                        label: 'Date of Birth',
                        controller: controller.dobController,
                        icon: Icons.calendar_today_outlined,
                        readOnly: true,
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2000),
                            firstDate: DateTime(1950),
                            lastDate: DateTime.now(),
                          );
                          if (date != null) {
                            controller.dobController.text =
                                '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
                          }
                        },
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return 'Date of birth is required';
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      Obx(
                        () => _ValidatedField(
                          label: 'Password',
                          controller: controller.passwordController,
                          hint: 'At least 6 characters',
                          icon: Icons.lock_outline,
                          obscureText: !controller.showPassword.value,
                          suffix: IconButton(
                            icon: Icon(
                              controller.showPassword.value ? Icons.visibility_off : Icons.visibility,
                            ),
                            onPressed: controller.togglePassword,
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Password is required';
                            if (v.length < 6) return 'Password must be at least 6 characters';
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      Obx(
                        () => GradientButton(
                          label: controller.isLoading.value ? 'Creating account...' : 'Create Account',
                          enabled: !controller.isLoading.value,
                          onPressed: controller.createAccount,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'We will email you a verification link after sign up.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: AppColors.mutedForeground),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: TextButton(
                          onPressed: Get.back,
                          child: const Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(text: 'Already have an account? ', style: TextStyle(color: AppColors.mutedForeground)),
                                TextSpan(text: 'Sign in', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ValidatedField extends StatelessWidget {
  const _ValidatedField({
    required this.label,
    required this.controller,
    this.hint,
    this.icon,
    this.obscureText = false,
    this.suffix,
    this.keyboardType,
    this.readOnly = false,
    this.onTap,
    this.validator,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final IconData? icon;
  final bool obscureText;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final bool readOnly;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: AppColors.mutedForeground)),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          readOnly: readOnly,
          onTap: onTap,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: icon != null ? Icon(icon, color: AppColors.mutedForeground, size: 22) : null,
            suffixIcon: suffix,
            filled: true,
            fillColor: AppColors.card,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.border)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.border)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
            errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.destructive)),
            focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.destructive, width: 2)),
          ),
        ),
      ],
    );
  }
}

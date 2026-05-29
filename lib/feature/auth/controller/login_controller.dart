import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';

class LoginController extends GetxController {
  final showPassword = false.obs;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void togglePassword() => showPassword.toggle();

  void signIn() => Get.offAllNamed(AppRoutes.home);

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

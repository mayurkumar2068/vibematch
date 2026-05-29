import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';

class ForgotPasswordController extends GetxController {
  final sent = false.obs;
  final emailController = TextEditingController();

  void sendResetLink() => sent.value = true;

  void tryAgain() => sent.value = false;

  void backToLogin() => Get.offNamed(AppRoutes.login);

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}

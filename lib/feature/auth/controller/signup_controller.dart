import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/widgets/app_dialog.dart';

class SignupController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final showPassword = false.obs;
  final isLoading = false.obs;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final dobController = TextEditingController();
  final passwordController = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  void togglePassword() => showPassword.toggle();

  Future<void> createAccount() async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final dob = dobController.text.trim();
    final password = passwordController.text;

    try {
      isLoading.value = true;

      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user == null) {
        throw FirebaseAuthException(code: 'user-not-found', message: 'Account could not be created.');
      }

      await user.sendEmailVerification();
      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'name': name,
        'email': email,
        'dob': dob,
        'profileImage': '',
        'bio': '',
        'isOnline': true,
        'profileCompleted': false,
        'emailVerified': false,
        'createdAt': FieldValue.serverTimestamp(),
      });

      isLoading.value = false;

      Get.offAllNamed(
        AppRoutes.emailVerification,
        arguments: email,
      );
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      AppDialog.error(title: 'Sign up failed', message: _mapAuthError(e));
    } catch (e) {
      isLoading.value = false;
      AppDialog.error(title: 'Sign up failed', message: e.toString());
    }
  }

  String _mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'This email is already registered. Try signing in instead.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'operation-not-allowed':
        return 'Email sign-up is not enabled. Check Firebase console settings.';
      default:
        return e.message ?? 'Something went wrong. Please try again.';
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    dobController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/core/widgets/app_dialog.dart';

class EmailVerificationController extends GetxController {
  final isLoading = false.obs;
  final isResending = false.obs;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  late final String email;

  @override
  void onInit() {
    super.onInit();
    email = Get.arguments as String? ?? _auth.currentUser?.email ?? '';
  }

  Future<void> resendVerificationLink() async {
    final user = _auth.currentUser;
    if (user == null) {
      AppDialog.error(title: 'Session expired', message: 'Please sign up again.');
      Get.offAllNamed(AppRoutes.signup);
      return;
    }

    try {
      isResending.value = true;
      await user.sendEmailVerification();
      AppDialog.success(
        title: 'Email sent',
        message: 'A new verification link was sent to $email.',
      );
    } on FirebaseAuthException catch (e) {
      AppDialog.error(title: 'Could not send email', message: e.message ?? e.code);
    } finally {
      isResending.value = false;
    }
  }

  Future<void> checkVerification() async {
    final user = _auth.currentUser;
    if (user == null) {
      AppDialog.error(title: 'Session expired', message: 'Please sign up again.');
      Get.offAllNamed(AppRoutes.signup);
      return;
    }

    try {
      isLoading.value = true;
      await user.reload();
      final refreshed = _auth.currentUser;

      if (refreshed?.emailVerified ?? false) {
        isLoading.value = false;
        Get.offAllNamed(AppRoutes.profileSetup);
        return;
      }

      isLoading.value = false;
      AppDialog.error(
        title: 'Not verified yet',
        message: 'Open the link in your email, then tap "I\'ve verified my email".',
      );
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      AppDialog.error(title: 'Verification check failed', message: e.message ?? e.code);
    }
  }

  void backToSignup() => Get.offAllNamed(AppRoutes.signup);
}

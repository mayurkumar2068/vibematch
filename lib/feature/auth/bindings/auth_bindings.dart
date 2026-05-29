import 'package:get/get.dart';
import 'package:vibematch/feature/auth/controller/email_verification_controller.dart';
import 'package:vibematch/feature/auth/controller/forgot_password_controller.dart';
import 'package:vibematch/feature/auth/controller/login_controller.dart';
import 'package:vibematch/feature/auth/controller/otp_controller.dart';
import 'package:vibematch/feature/auth/controller/signup_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LoginController());
  }
}

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SignupController());
  }
}

class EmailVerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(EmailVerificationController());
  }
}

class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(OtpController());
  }
}

class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ForgotPasswordController());
  }
}

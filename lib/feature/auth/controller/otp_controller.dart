import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';

class OtpController extends GetxController {
  final digits = List<String>.filled(6, '').obs;
  final isComplete = false.obs;

  void updateDigit(int index, String value) {
    if (value.length > 1) return;
    digits[index] = value;
    isComplete.value = digits.every((d) => d.isNotEmpty);
  }

  void verify() => Get.offNamed(AppRoutes.profileSetup);
}

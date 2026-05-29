import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    Future.delayed(const Duration(seconds: 3), () {
      if (isClosed) return;
      Get.offAllNamed(AppRoutes.onboarding);
    });
  }
}

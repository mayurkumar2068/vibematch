import 'package:get/get.dart';
import 'package:vibematch/feature/premium/controller/premium_controller.dart';

class PremiumBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PremiumController());
  }
}

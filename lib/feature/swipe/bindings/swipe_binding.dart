import 'package:get/get.dart';
import 'package:vibematch/feature/swipe/controller/swipe_controller.dart';

class SwipeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SwipeController());
  }
}

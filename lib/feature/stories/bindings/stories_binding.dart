import 'package:get/get.dart';
import 'package:vibematch/feature/stories/controller/stories_controller.dart';

class StoriesBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(StoriesController());
  }
}

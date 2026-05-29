import 'package:get/get.dart';
import 'package:vibematch/feature/ai_assistant/controller/ai_assistant_controller.dart';

class AiAssistantBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AiAssistantController());
  }
}

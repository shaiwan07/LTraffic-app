import 'package:get/get.dart';

import '../controllers/safety_protocol_controller.dart';

class SafetyProtocolBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SafetyProtocolController>(
      () => SafetyProtocolController(),
    );
  }
}

import 'package:get/get.dart';

import '../controllers/l_traffic_project_wildanet_controller.dart';

class LTrafficProjectWildanetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LTrafficProjectWildanetController>(
      () => LTrafficProjectWildanetController(),
    );
  }
}

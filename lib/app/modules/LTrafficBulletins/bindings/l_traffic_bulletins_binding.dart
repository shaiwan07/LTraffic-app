import 'package:get/get.dart';

import '../controllers/l_traffic_bulletins_controller.dart';

class LTrafficBulletinsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LTrafficBulletinsController>(
      () => LTrafficBulletinsController(),
    );
  }
}

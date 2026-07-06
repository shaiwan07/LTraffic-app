import 'package:get/get.dart';

import '../controllers/nav_bar_scree_controller.dart';

class NavBarScreeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NavBarScreeController>(
      () => NavBarScreeController(),
    );
  }
}

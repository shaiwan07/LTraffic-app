import 'package:get/get.dart';

import '../controllers/l_traffic_contacts_controller.dart';

class LTrafficContactsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LTrafficContactsController>(
      () => LTrafficContactsController(),
    );
  }
}

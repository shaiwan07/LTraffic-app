import 'package:get/get.dart';

import '../controllers/l_traffic_documents_area_controller.dart';

class LTrafficDocumentsAreaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LTrafficDocumentsAreaController>(
      () => LTrafficDocumentsAreaController(),
    );
  }
}

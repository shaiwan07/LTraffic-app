import 'package:get/get.dart';

import '../controllers/co_s_h_h_documents_controller.dart';

class CoSHHDocumentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CoSHHDocumentsController>(
      () => CoSHHDocumentsController(),
    );
  }
}

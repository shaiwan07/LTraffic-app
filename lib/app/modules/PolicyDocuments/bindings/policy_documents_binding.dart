import 'package:get/get.dart';

import '../controllers/policy_documents_controller.dart';

class PolicyDocumentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PolicyDocumentsController>(
      () => PolicyDocumentsController(),
    );
  }
}

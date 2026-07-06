import 'package:get/get.dart';

import '../controllers/process_documents_controller.dart';

class ProcessDocumentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProcessDocumentsController>(
      () => ProcessDocumentsController(),
    );
  }
}

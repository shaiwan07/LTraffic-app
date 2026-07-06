import 'package:get/get.dart';

import '../controllers/method_statement_documents_controller.dart';

class MethodStatementDocumentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MethodStatementDocumentsController>(
      () => MethodStatementDocumentsController(),
    );
  }
}

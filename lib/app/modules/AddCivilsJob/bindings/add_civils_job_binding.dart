import 'package:get/get.dart';

import '../controllers/add_civils_job_controller.dart';

class AddCivilsJobBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddCivilsJobController>(
      () => AddCivilsJobController(),
    );
  }
}

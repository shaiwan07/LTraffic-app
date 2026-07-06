import 'package:get/get.dart';

import '../controllers/completed_vehicle_checks_controller.dart';

class CompletedVehicleChecksBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CompletedVehicleChecksController>(
      () => CompletedVehicleChecksController(),
    );
  }
}

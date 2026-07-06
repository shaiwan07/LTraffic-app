import 'package:get/get.dart';

import '../controllers/add_timesheet_controller.dart';

class AddTimesheetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddTimesheetController>(
      () => AddTimesheetController(),
    );
  }
}

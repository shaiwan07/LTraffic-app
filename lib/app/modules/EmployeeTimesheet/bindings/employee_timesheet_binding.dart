import 'package:get/get.dart';

import '../controllers/employee_timesheet_controller.dart';

class EmployeeTimesheetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EmployeeTimesheetController>(
      () => EmployeeTimesheetController(),
    );
  }
}

import 'package:get/get.dart';

import '../controllers/account_profile_controller.dart';

class AccountProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AccountProfileController>(
      () => AccountProfileController(),
    );
  }
}

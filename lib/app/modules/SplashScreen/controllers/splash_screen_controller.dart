import 'package:get/get.dart';

import '../../../data/apis/api_methods/api_methods.dart';
import '../../../routes/app_pages.dart';

class SplashScreenController extends GetxController {
  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _manageSession();
  }

  Future<void> _manageSession() async {
    // Hold the splash for at least 2.5 seconds
    await Future.delayed(const Duration(milliseconds: 2500));

    final loggedIn = await ApiMethods.isLoggedIn();

    if (loggedIn) {
      Get.offAndToNamed(Routes.HOME);
    } else {
      Get.offAndToNamed(Routes.WELCOME_SCREEN);
    }
  }

  void increment() => count.value++;
}

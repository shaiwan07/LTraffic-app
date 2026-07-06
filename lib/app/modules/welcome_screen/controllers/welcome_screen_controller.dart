import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';

class WelcomeScreenController extends GetxController {
  final count = 0.obs;

  final PageController pageController = PageController();

  int currentPage = 0;

  double get progress => currentPage == 0
      ? 0.3
      : currentPage == 1
      ? 0.5
      : 1.0; // 0 = 50%, 1 = 100%

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;
}

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../common/common_widgets.dart';
import '../../../data/constants/image_constants.dart';
import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        controller.count.value;
        return SafeArea(
          top: false,
          bottom: true,
          child: CommonWidgets.appIcons(
            assetName: ImageConstants.imageSplash,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        );
      }),
    );
  }
}


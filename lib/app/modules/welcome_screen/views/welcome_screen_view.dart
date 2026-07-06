
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../data/constants/image_constants.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';
import '../controllers/welcome_screen_controller.dart';

class WelcomeScreenView extends GetView<WelcomeScreenController> {
  const WelcomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      controller.count.value;
      return Scaffold(
        backgroundColor: primary3Color,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView(
                  controller: controller.pageController,
                  onPageChanged: (index) {
                    controller.currentPage = index;
                    controller.increment();
                  },
                  children: [
                    buildPage(
                      index: 0,
                      title: StringConstants.welcomePageTitle1.tr,
                      description: StringConstants.welcomePageSubTitle1.tr,
                      image: ImageConstants.imageWelcome1,
                      context: context,
                    ),
                    buildPage(
                      index: 1,
                      title: StringConstants.welcomePageTitle2.tr,
                      description: StringConstants.welcomePageSubTitle2.tr,
                      image: ImageConstants.imageWelcome2,
                      context: context,
                    ),
                    buildPage(
                      index: 2,
                      title: StringConstants.welcomePageTitle3.tr,
                      description: StringConstants.welcomePageSubTitle3.tr,
                      image: ImageConstants.imageWelcome3,
                      context: context,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  SizedBox(width: 30.px),
                  InkWell(
                    onTap: () {
                      Get.toNamed(Routes.LOGIN_SCREEN);
                    },
                    child: Container(
                      padding: EdgeInsets.all(12.px),
                      height: 50,
                      width: 90,
                      decoration: BoxDecoration(
                        color: primary3Color,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: Text(
                          StringConstants.skip.tr,
                          maxLines: 2,
                          softWrap: true,
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            fontSize: 17.px,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Spacer(),
                  SmoothPageIndicator(
                    controller: controller.pageController,
                    count: 3,
                    effect: WormEffect(
                      dotHeight: 8,
                      dotWidth: 8,
                      activeDotColor: primaryColor,
                      dotColor: Colors.grey.shade400,
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.all(7.px), // Outer padding
                    child: GestureDetector(
                      onTap: () {
                        if (controller.currentPage == 2) {
                          Get.toNamed(Routes.LOGIN_SCREEN);
                        } else {
                          controller.pageController.nextPage(
                            duration: Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            height: 64,
                            width: 64,
                            child: Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()
                                ..scale(-1.0, 1.0), // Flip horizontally
                              child: CircularProgressIndicator(
                                value: controller.progress,
                                strokeWidth: 4,
                                backgroundColor: primaryLiteColor.withOpacity(0.5),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  primaryColor,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  primaryLiteColor,
                                  primaryColor,
                                ],
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 30.px),
                ],
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      );
    });
  }

  Widget buildPage({
    required String title,
    required int index,
    required String description,
    required String image,
    required BuildContext context,
  }) {
    return Stack(
      children: [
        Center(
          child:
               CommonWidgets.appIcons(
                  assetName: image,
                  height: ResponsiveSize.height(context, 282.px),
                  width: MediaQuery.sizeOf(context).width - 60,
                )
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: 150,
            width: MediaQuery.sizeOf(context).width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.0),
                  Colors.white.withOpacity(0.2),
                  Colors.white.withOpacity(0.4),
                  Colors.white.withOpacity(0.6),
                  Colors.white.withOpacity(0.8),
                  Colors.white.withOpacity(1),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: ResponsiveSize.height(context, 45.px)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15.px,
                      fontWeight: FontWeight.w700,
                      color: textFieldHintColor,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    description,
                    maxLines: 2,
                    softWrap: true,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.px,
                      fontWeight: FontWeight.w400,
                      color: textFieldHintColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

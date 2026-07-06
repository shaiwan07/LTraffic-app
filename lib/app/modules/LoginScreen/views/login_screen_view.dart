import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../common/text_styles.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../data/constants/string_constants.dart';

import '../controllers/login_screen_controller.dart';

class LoginScreenView extends GetView<LoginScreenController> {
  const LoginScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        return Stack(
          children: [
            // 🔵 Top Right Light Shape
            Positioned(
              right: -80,
              top: -60,
              child: Container(
                height: 260,
                width: 260,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF7FF),
                  borderRadius: BorderRadius.circular(200),
                ),
              ),
            ),

            // 🔵 Bottom Left Shape
            Positioned(
              left: -90,
              bottom: -70,
              child: Container(
                height: 280,
                width: 280,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF7FF),
                  borderRadius: BorderRadius.circular(200),
                ),
              ),
            ),

            // MAIN CONTENT
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: Form(
                  key: controller.formKeySignIN,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),

                      const SizedBox(height: 60),

                      // LOGO
                      CommonWidgets.appIcons(
                        assetName: IconConstants.lTrafficLogo,
                        height: ResponsiveSize.height(context, 58.px),
                        width: ResponsiveSize.width(context, 227.px),
                      ),

                      const SizedBox(height: 60),

                      // TITLE
                      Text(
                        "Welcome Back!",
                        style: TextStyle(
                          fontSize: 24,
                          color: headingBlack,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        "Manage Your Account",
                        style: TextStyle(
                          color: subHeadingBlack,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 42),

                      CommonWidgets.commonTextFieldForMobile(
                        controller: controller.emailController,
                        validator: controller.emailValidator,
                        labelText: StringConstants.email.tr,
                        borderRadius: 40,
                        hintText: StringConstants.emailAddress.tr,
                        hintStyle: MyTextStyle.titleStyle12b,
                        errorStyle: TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        labelStyle: MyTextStyle.titleStyleCustom(
                          12,
                          FontWeight.w500,
                          Colors.black.withValues(alpha: 0.8),
                        ),
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        keyboardType: TextInputType.emailAddress,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: textFieldBorderColor,
                            width: 2.px,
                          ),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textFieldBorderColor),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textFieldBorderColor),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textFieldBorderColor),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textFieldBorderColor),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 20,
                        ),
                        context: context,
                      ),
                      const SizedBox(height: 16),
                      CommonWidgets.commonTextFieldForMobile(
                        obscureText: controller.passwordHide.value,
                        validator: controller.passwordValidator,
                        maxLines: 1,
                        controller: controller.passwordController,
                        labelText: StringConstants.password.tr,
                        borderRadius: 40,
                        hintText: StringConstants.password.tr,
                        hintStyle: MyTextStyle.titleStyle12b,
                        errorStyle: TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                        labelStyle: MyTextStyle.titleStyleCustom(
                          12,
                          FontWeight.w500,
                          Colors.black.withValues(alpha: 0.8),
                        ),
                        keyboardType: TextInputType.text,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: textFieldBorderColor,
                            width: 2.px,
                          ),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textFieldBorderColor),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: primaryColor),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textFieldBorderColor),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textFieldBorderColor),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textFieldBorderColor),
                          borderRadius: BorderRadius.circular(15.px),
                        ),
                        suffixIcon: GestureDetector(
                          onTap: () => controller.clickOnPasswordEyeButton(),
                          child: Icon(
                            controller.passwordHide.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: greyColor,
                            size: 20.px,
                          ),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 20,
                        ),
                        context: context,
                      ),
                      const SizedBox(height: 25),

                      Obx(() {
                        return Stack(
                          children: [
                            Container(
                              height: 55,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                gradient: const LinearGradient(
                                  colors: [primaryColor, primaryColor],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                              ),
                              child: ElevatedButton(
                                onPressed: () {
                                  controller.clickToLogin();
                                  // if (controller.formKeySignIN.currentState!
                                  //     .validate()) {
                                  //   controller.showLoading.value = true;
                                  //   controller.clickToLogin();
                                  // } else {
                                  //   FocusManager.instance.primaryFocus!.unfocus();
                                  // }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: controller.showLoading.value
                                    ? SizedBox()
                                    : Text(
                                        StringConstants.login,
                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                              ),
                            ),

                            /// 🔥 Loader on top of button
                            Obx(() {
                              return controller.showLoading.value
                                  ? Container(
                                      height: 55,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        color: Colors.black.withValues(alpha: 0.25),
                                      ),
                                      child: const Center(
                                        child: SizedBox(
                                          height: 24,
                                          width: 24,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink();
                            }),
                          ],
                        );
                      }),

                      Spacer(),

                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.center,
                      //   children: [
                      //     Text(
                      //       StringConstants.doNotHaveAnAccount.tr,
                      //       style: TextStyle(color: Colors.black),
                      //     ),
                      //     GestureDetector(
                      //       onTap: () {
                      //         Get.offNamed(Routes.SAFETY_PROTOCOL);
                      //       },
                      //       child: Text(
                      //         StringConstants.signUp.tr,
                      //         style: TextStyle(
                      //           color: primaryLiteColor,
                      //           fontWeight: FontWeight.w600,
                      //         ),
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

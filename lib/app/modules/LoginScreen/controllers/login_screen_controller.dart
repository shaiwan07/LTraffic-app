import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../common/common_widgets.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/constants/string_constants.dart';
import '../../../routes/app_pages.dart';

class LoginScreenController extends GetxController {
  var formKeySignIN = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final showLoading = false.obs;
  final count = 0.obs;
  final passwordHide = true.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void increment() => count.value++;

  void clickOnPasswordEyeButton() {
    passwordHide.value = !passwordHide.value;
    increment();
  }

  // ── Validators ─────────────────────────────────────────────────────────────

  FormFieldValidator<String>? emailValidator = (String? value) {
    final regex = RegExp(
      r'^(([^<>()\[\]\\.,;:\s@"]+(\.[^<>()\[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    );
    final input = value?.trim() ?? '';
    if (input.isEmpty) return StringConstants.emailIsRequired.tr;
    if (!regex.hasMatch(input)) return StringConstants.invalidEmail.tr;
    return null;
  };

  FormFieldValidator<String>? passwordValidator = (String? value) {
    final pass = value ?? '';
    if (pass.isEmpty) return StringConstants.passWordIsRequired.tr;
    if (pass.length < 6) return StringConstants.passwordIsMustBeSix.tr;
    return null;
  };

  // ── Login ──────────────────────────────────────────────────────────────────

  void clickToLogin() {
    if (formKeySignIN.currentState!.validate()) {
      FocusManager.instance.primaryFocus?.unfocus();
      signInApiCalling();
    }
  }

  Future<void> signInApiCalling() async {
    if (!await CommonWidgets.internetConnectionCheckerMethod()) {
      CommonWidgets.snackBarView(
        title: StringConstants.internetConnectionFail.tr,
      );
      return;
    }

    showLoading.value = true;

    try {
      final result = await ApiMethods.login(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      showLoading.value = false;

      if (result == null) {
        CommonWidgets.showMyToastMessage(
          'Something went wrong. Please try again.',
        );
        return;
      }

      if (result.success) {
        // Session is already saved inside ApiMethods.login → saveSession()
        emailController.clear();
        passwordController.clear();
        Get.offAllNamed(Routes.SAFETY_PROTOCOL);
      } else {
        CommonWidgets.showMyToastMessage(
          result.message.isNotEmpty ? result.message : 'Invalid credentials.',
        );
      }
    } catch (e) {
      showLoading.value = false;
      CommonWidgets.showMyToastMessage('An unexpected error occurred.');
    }
  }
}

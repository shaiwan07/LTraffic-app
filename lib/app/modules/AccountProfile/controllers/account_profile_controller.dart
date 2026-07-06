import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class AccountProfileController extends GetxController {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  final selectedCountryCode = '+1'.obs;
  final selectedCountryFlag = '🇺🇸'.obs;
  Rx<File?> profileImage = Rx<File?>(null);

  @override
  void onInit() {
    super.onInit();
    // Pre-fill with existing data
    firstNameController.text = 'Mark';
    lastNameController.text = 'Mark';
    emailController.text = 'david@gmail.com';
    phoneController.text = '000-000-0000';
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      profileImage.value = File(picked.path);
    }
  }

  void updateProfile() {
    // TODO: implement update logic
    Get.snackbar(
      'Success',
      'Profile updated successfully',
      backgroundColor: const Color(0xFF1468AB),
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );
  }
}
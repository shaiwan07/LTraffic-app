import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import '../../../common/colors.dart';
class AddCivilsJobController extends GetxController {
  // ── Form key ──────────────────────────────────────────────────────────────
  final formKey = GlobalKey<FormState>();

  // ── Text controllers ──────────────────────────────────────────────────────
  final jobNumberCtrl = TextEditingController();
  final locationCtrl = TextEditingController();
  final postCodeCtrl = TextEditingController();
  final notesCtrl = TextEditingController();
  final startDateCtrl = TextEditingController();
  final endDateCtrl = TextEditingController();

  // ── Dropdown selections ───────────────────────────────────────────────────
  final selectedJobStatus = RxnString();
  final selectedAssignedTo = RxnString();
  final selectedClient = RxnString();
  final selectedAuthority = RxnString();
  final selectedCommunity = RxnString();
  final selectedPermitStatus = RxnString();

  // ── Dropdown errors ───────────────────────────────────────────────────────
  final jobStatusError = RxnString();
  final assignedToError = RxnString();
  final clientError = RxnString();
  final authorityError = RxnString();
  final communityError = RxnString();
  final permitStatusError = RxnString();
  final startDateError = RxnString();
  final endDateError = RxnString();

  // ── Uploaded file ─────────────────────────────────────────────────────────
  final uploadedFile = Rxn<File>();
  final uploadedFileName = RxnString();

  // ── Loading ───────────────────────────────────────────────────────────────
  final isSubmitting = false.obs;

  // ── Dropdown options ──────────────────────────────────────────────────────
  final List<String> jobStatusOptions = [
    'Active',
    'Pending',
    'On Hold',
    'Completed',
    'Cancelled',
  ];

  final List<String> assignedToOptions = [
    'Anthony Louch',
    'Ben Louch',
    'Daniel Louch',
    'Krzysztof Moleda',
    'Sarah Mitchell',
    'James Turner',
  ];

  final List<String> clientOptions = [
    'Transport for London',
    'Network Rail',
    'HS2',
    'West Yorkshire Combined',
    'Strathclyde Partnership',
  ];

  final List<String> authorityOptions = [
    'London Borough of Camden',
    'City of Westminster',
    'Manchester City Council',
    'Birmingham City Council',
    'Leeds City Council',
  ];

  final List<String> communityOptions = [
    'Wildanet',
    'Openreach',
    'Virgin Media',
    'BT',
    'Sky',
  ];

  final List<String> permitStatusOptions = [
    'Pending',
    'Approved',
    'Rejected',
    'Not Required',
    'Under Review',
  ];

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
    jobNumberCtrl.dispose();
    locationCtrl.dispose();
    postCodeCtrl.dispose();
    notesCtrl.dispose();
    startDateCtrl.dispose();
    endDateCtrl.dispose();
    super.onClose();
  }

  // ── Date picker ───────────────────────────────────────────────────────────
  Future<void> pickDate(BuildContext context, {required bool isStart}) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme:  ColorScheme.light(
            primary: primaryColor,
            onPrimary: primary3Color,
            onSurface: headingBlack,
          ),
        ),
        child: child!,
      ),
    );

    if (picked != null) {
      final formatted =
          '${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year} 00:00';
      if (isStart) {
        startDateCtrl.text = formatted;
        startDateError.value = null;
      } else {
        endDateCtrl.text = formatted;
        endDateError.value = null;
      }
    }
  }

  // ── File picker ───────────────────────────────────────────────────────────
  Future<void> pickFile() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      uploadedFile.value = File(picked.path);
      uploadedFileName.value = picked.name;
    }
  }

  void removeFile() {
    uploadedFile.value = null;
    uploadedFileName.value = null;
  }

  // ── Dropdown setters ──────────────────────────────────────────────────────
  void setJobStatus(String? v) {
    selectedJobStatus.value = v;
    jobStatusError.value = null;
  }

  void setAssignedTo(String? v) {
    selectedAssignedTo.value = v;
    assignedToError.value = null;
  }

  void setClient(String? v) {
    selectedClient.value = v;
    clientError.value = null;
  }

  void setAuthority(String? v) {
    selectedAuthority.value = v;
    authorityError.value = null;
  }

  void setCommunity(String? v) {
    selectedCommunity.value = v;
    communityError.value = null;
  }

  void setPermitStatus(String? v) {
    selectedPermitStatus.value = v;
    permitStatusError.value = null;
  }

  // ── Validation ────────────────────────────────────────────────────────────
  bool _validateAll() {
    bool valid = true;

    // Dropdowns
    if (selectedJobStatus.value == null) {
      jobStatusError.value = 'Please select a job status';
      valid = false;
    }
    if (selectedAssignedTo.value == null) {
      assignedToError.value = 'Please select assignee';
      valid = false;
    }
    if (selectedClient.value == null) {
      clientError.value = 'Please select a client';
      valid = false;
    }
    if (selectedAuthority.value == null) {
      authorityError.value = 'Please select authority';
      valid = false;
    }
    if (selectedCommunity.value == null) {
      communityError.value = 'Please select community';
      valid = false;
    }
    if (selectedPermitStatus.value == null) {
      permitStatusError.value = 'Please select permit status';
      valid = false;
    }

    // Date fields
    if (startDateCtrl.text.trim().isEmpty) {
      startDateError.value = 'Please select a start date';
      valid = false;
    }
    if (endDateCtrl.text.trim().isEmpty) {
      endDateError.value = 'Please select an end date';
      valid = false;
    }

    // Text form fields (handled by Form validator)
    if (!(formKey.currentState?.validate() ?? false)) {
      valid = false;
    }

    return valid;
  }

  // ── Submit ────────────────────────────────────────────────────────────────
  Future<void> onSubmit() async {
    if (!_validateAll()) {
      Get.snackbar(
        'Validation Error',
        'Please fill in all required fields.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: statusRed,
        colorText: primary3Color,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    isSubmitting.value = true;
    await Future.delayed(const Duration(seconds: 1)); // simulate API call
    isSubmitting.value = false;

    Get.snackbar(
      'Success',
      'Civils job added successfully.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: statusGreen,
      colorText: primary3Color,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );

    Get.back();
  }
}
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../common/colors.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  MODEL
// ─────────────────────────────────────────────────────────────────────────────
class DayTimesheetEntry {
  final String day;
  final String date;
  final TextEditingController hoursCtrl;
  final TextEditingController locationCtrl;
  String? selectedActivity;
  String? selectedContract;

  DayTimesheetEntry({
    required this.day,
    required this.date,
  })  : hoursCtrl = TextEditingController(),
        locationCtrl = TextEditingController();

  void dispose() {
    hoursCtrl.dispose();
    locationCtrl.dispose();
  }

  bool get isValid =>
      hoursCtrl.text.trim().isNotEmpty &&
          locationCtrl.text.trim().isNotEmpty &&
          selectedActivity != null &&
          selectedContract != null;
}

// ─────────────────────────────────────────────────────────────────────────────
//  CONTROLLER
// ─────────────────────────────────────────────────────────────────────────────
class AddTimesheetController extends GetxController {
  // ── Meta ──────────────────────────────────────────────────────────────────
  final String weekCommencing = 'Monday - 09/02/2026';
  final String employeeName = 'Test';
  final int employeeId = 241;

  // ── Days (Mon–Sun) ────────────────────────────────────────────────────────
  final List<DayTimesheetEntry> days = [
    DayTimesheetEntry(day: 'Monday', date: '09/02/2026'),
    DayTimesheetEntry(day: 'Tuesday', date: '10/02/2026'),
    DayTimesheetEntry(day: 'Wednesday', date: '11/02/2026'),
    DayTimesheetEntry(day: 'Thursday', date: '12/02/2026'),
    DayTimesheetEntry(day: 'Friday', date: '13/02/2026'),
    DayTimesheetEntry(day: 'Saturday', date: '14/02/2026'),
    DayTimesheetEntry(day: 'Sunday', date: '15/02/2026'),
  ];

  // ── Current step (0–6) ────────────────────────────────────────────────────
  final currentStep = 0.obs;

  // ── Dropdown options ──────────────────────────────────────────────────────
  final List<String> activityOptions = [
    'Civils Installation',
    'Cable Pulling',
    'Testing & Commissioning',
    'Survey',
    'Maintenance',
    'Other',
  ];

  final List<String> contractOptions = [
    'London - Transport for London',
    'Manchester - Network Rail',
    'Birmingham - HS2',
    'Leeds - West Yorkshire Combined',
    'Glasgow - Strathclyde',
  ];

  // ── Reactive helpers ──────────────────────────────────────────────────────
  // Triggers UI rebuild when dropdown changes
  final _tick = 0.obs;
  void _refresh() => _tick.value++;

  @override
  void onClose() {
    for (final d in days) {
      d.dispose();
    }
    super.onClose();
  }

  // ── Navigation ────────────────────────────────────────────────────────────
  void goNext() {
    if (currentStep.value < days.length - 1) {
      currentStep.value++;
    }
  }

  void goPrev() {
    if (currentStep.value > 0) {
      currentStep.value--;
    } else {
      Get.back();
    }
  }

  void goToStep(int index) => currentStep.value = index;

  // ── Dropdown setters ──────────────────────────────────────────────────────
  void setActivity(int dayIndex, String? value) {
    days[dayIndex].selectedActivity = value;
    _refresh();
  }

  void setContract(int dayIndex, String? value) {
    days[dayIndex].selectedContract = value;
    _refresh();
  }

  String? getActivity(int dayIndex) => days[dayIndex].selectedActivity;
  String? getContract(int dayIndex) => days[dayIndex].selectedContract;

  // ── Submit ────────────────────────────────────────────────────────────────
  void onSubmit() {
    // Validate current day
    final current = days[currentStep.value];
    if (!current.isValid) {
      Get.snackbar(
        'Incomplete',
        'Please fill in all fields for ${current.day}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: statusRed,
        colorText: primary3Color,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    // Check all days filled
    final incomplete = days.where((d) => !d.isValid).toList();
    if (incomplete.isNotEmpty) {
      Get.snackbar(
        'Incomplete Days',
        '${incomplete.length} day(s) still need data. Fill all days before submitting.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: statusAmber,
        colorText: primary3Color,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        duration: const Duration(seconds: 3),
      );
      return;
    }

    Get.snackbar(
      'Submitted!',
      'Timesheet submitted successfully.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: statusGreen,
      colorText: primary3Color,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
    Get.back();
  }

  // Exposes tick so Obx rebuilds on dropdown change
  int get tick => _tick.value;
}
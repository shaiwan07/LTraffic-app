import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ltraffic_app/app/routes/app_pages.dart';

import '../../../common/colors.dart';
import '../employee_timesheet_detailScreen.dart';


class EmployeeTimesheetController extends GetxController {

  // Tab: 0 = Open, 1 = Closed
  final selectedTab = 0.obs;

  // Search
  final searchQuery = ''.obs;
  final searchCtrl = TextEditingController();

  // Loading state
  final isLoading = false.obs;

  // Raw data
  final RxList<TimesheetModel> allTimesheets = <TimesheetModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadDummyData();
    searchCtrl.addListener(() => searchQuery.value = searchCtrl.text);
  }

  @override
  void onClose() {
    searchCtrl.dispose();
    super.onClose();
  }

  void _loadDummyData() {
    isLoading.value = true;
    Future.delayed(const Duration(milliseconds: 600), () {
      allTimesheets.assignAll([
        TimesheetModel(
          id: 1521,
          operativeName: 'Johan Doe',
          operativeId: 25133,
          weekCommencing: 'Monday - 09/02/2026',
          status: TimesheetStatus.submitted,
        ),
        TimesheetModel(
          id: 1522,
          operativeName: 'Sarah Miller',
          operativeId: 11083,
          weekCommencing: 'Monday - 09/02/2026',
          status: TimesheetStatus.submitted,
        ),
        TimesheetModel(
          id: 1523,
          operativeName: 'James Wilson',
          operativeId: 11084,
          weekCommencing: 'Monday - 02/02/2026',
          status: TimesheetStatus.approved,
        ),
        TimesheetModel(
          id: 1524,
          operativeName: 'Emily Clark',
          operativeId: 11085,
          weekCommencing: 'Monday - 26/01/2026',
          status: TimesheetStatus.pending,
        ),
        TimesheetModel(
          id: 1525,
          operativeName: 'Michael Scott',
          operativeId: 11086,
          weekCommencing: 'Monday - 19/01/2026',
          status: TimesheetStatus.rejected,
        ),
        TimesheetModel(
          id: 1526,
          operativeName: 'Johan Doe',
          operativeId: 11082,
          weekCommencing: 'Monday - 12/01/2026',
          status: TimesheetStatus.approved,
        ),
        TimesheetModel(
          id: 1527,
          operativeName: 'Sarah Miller',
          operativeId: 11083,
          weekCommencing: 'Monday - 05/01/2026',
          status: TimesheetStatus.pending,
        ),
      ]);
      isLoading.value = false;
    });
  }

  // Open = submitted / pending | Closed = approved / rejected
  List<TimesheetModel> get filteredTimesheets {
    final q = searchQuery.value.toLowerCase();
    return allTimesheets.where((t) {
      final matchTab = selectedTab.value == 0
          ? (t.status == TimesheetStatus.submitted ||
          t.status == TimesheetStatus.pending)
          : (t.status == TimesheetStatus.approved ||
          t.status == TimesheetStatus.rejected);
      final matchSearch = q.isEmpty ||
          t.operativeName.toLowerCase().contains(q) ||
          t.operativeId.toString().contains(q) ||
          t.weekCommencing.toLowerCase().contains(q);
      return matchTab && matchSearch;
    }).toList();
  }

  void selectTab(int index) => selectedTab.value = index;

  void clearSearch() {
    searchCtrl.clear();
    searchQuery.value = '';
  }

  void onAddTimesheet() {
    Get.toNamed(Routes.ADD_TIMESHEET);
  }

  /// Opens the detail screen as a modal bottom sheet
  void onViewDetails(TimesheetModel t) {
    Get.bottomSheet(
      EmployeeTimesheetDetailScreen(timesheet: t),
      isScrollControlled: true,
      backgroundColor: primary3Color,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAlias,
      // Make it take up ~95% of screen height so it feels full-screen
      ignoreSafeArea: false,
      enterBottomSheetDuration: const Duration(milliseconds: 300),
      exitBottomSheetDuration: const Duration(milliseconds: 250),
    );
  }

  void onPdfReport(TimesheetModel t) {
    Get.snackbar(
      'PDF Report',
      'Generating PDF for ${t.operativeName}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: liteGreen,
      colorText: primary3Color,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  // ── Status helpers ──────────────────────────────────────────────────────
  String statusLabel(TimesheetStatus s) {
    switch (s) {
      case TimesheetStatus.submitted:
        return 'Submitted';
      case TimesheetStatus.pending:
        return 'Pending';
      case TimesheetStatus.approved:
        return 'Approved';
      case TimesheetStatus.rejected:
        return 'Rejected';
    }
  }

  Color statusBgColor(TimesheetStatus s) {
    switch (s) {
      case TimesheetStatus.submitted:
        return statusGreenBg;
      case TimesheetStatus.pending:
        return statusAmberBg;
      case TimesheetStatus.approved:
        return liteBlue;
      case TimesheetStatus.rejected:
        return statusRedBg;
    }
  }

  Color statusTextColor(TimesheetStatus s) {
    switch (s) {
      case TimesheetStatus.submitted:
        return statusGreen;
      case TimesheetStatus.pending:
        return statusAmber;
      case TimesheetStatus.approved:
        return primaryColor;
      case TimesheetStatus.rejected:
        return statusRed;
    }
  }
}

// ── Model ──────────────────────────────────────────────────────────────────
class TimesheetModel {
  final int id;
  final String operativeName;
  final int operativeId;
  final String weekCommencing;
  final TimesheetStatus status;

  TimesheetModel({
    required this.id,
    required this.operativeName,
    required this.operativeId,
    required this.weekCommencing,
    required this.status,
  });
}

enum TimesheetStatus { submitted, pending, approved, rejected }
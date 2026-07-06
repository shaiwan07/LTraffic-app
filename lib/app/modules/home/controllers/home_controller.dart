import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/auth_model.dart';
import '../../../data/apis/api_models/dashboard_model.dart';
import '../../../data/constants/icons_constant.dart';
import '../../../routes/app_pages.dart';

// ── Task priority enum ──────────────────────────────────────────────────────
enum TaskPriority { high, medium, low }

// ── Pending task model (kept for static demo tasks) ────────────────────────
class PendingTask {
  final String title;
  final String description;
  final String dueDate;
  final TaskPriority priority;
  final bool isOverdue;

  const PendingTask({
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    this.isOverdue = false,
  });
}

// ── Resource menu item model ────────────────────────────────────────────────
class ResourceItem {
  final String label;
  final String iconAsset;
  final VoidCallback? onTap;

  const ResourceItem({
    required this.label,
    required this.iconAsset,
    this.onTap,
  });
}

// ── Controller ──────────────────────────────────────────────────────────────
class HomeController extends GetxController {
  // ── Header / user ─────────────────────────────────────────────────────────
  final userName = ''.obs;
  final userTeam = ''.obs;
  final currentDate = ''.obs;
  final isLoadingUser = false.obs;

  // ── Dashboard ─────────────────────────────────────────────────────────────
  final isLoadingDashboard = false.obs;

  // Stats
  final pendingTimesheets = 0.obs;
  final submittedTimesheets = 0.obs;
  final unreadBulletins = 0.obs;
  final vehicleChecks = 0.obs;

  // Incidents summary
  final incidentsSummary = <IncidentSummary>[].obs;

  // Recent timesheets
  final recentTimesheets = <RecentTimesheet>[].obs;

  // ── Resource area items ───────────────────────────────────────────────────
  List<ResourceItem> get resourceItems => [
        ResourceItem(
          label: 'Report An Incident',
          iconAsset: IconConstants.reportIncident,
          onTap: () => Get.toNamed(Routes.REPORT_INCIDENT),
        ),
        ResourceItem(
          label: 'Team Up Calender',
          iconAsset: IconConstants.teamCalender,
          onTap: () {},
        ),
        ResourceItem(
          label: 'Vehicle Check Log',
          iconAsset: IconConstants.vehicleCheckLog,
          onTap: () => Get.toNamed(Routes.COMPLETED_VEHICLE_CHECKS),
        ),
        ResourceItem(
          label: 'Timesheets',
          iconAsset: IconConstants.timeSheets,
          onTap: () => Get.toNamed(Routes.EMPLOYEE_TIMESHEET),
        ),
        ResourceItem(
          label: 'LTraffic Documents',
          iconAsset: IconConstants.lTrafficDocuments,
          onTap: () => Get.toNamed(Routes.L_TRAFFIC_DOCUMENTS_AREA),
        ),
        ResourceItem(
          label: 'Contact Directory',
          iconAsset: IconConstants.contactDirectory,
          onTap: () => Get.toNamed(Routes.L_TRAFFIC_CONTACTS),
        ),
        ResourceItem(
          label: 'Wildanet Project',
          iconAsset: IconConstants.wildaNetProject,
          onTap: () => Get.toNamed(Routes.L_TRAFFIC_PROJECT_WILDANET),
        ),
        ResourceItem(
          label: 'PIA & Fibre Risk',
          iconAsset: IconConstants.piaFibreRisk,
          onTap: () {},
        ),
        ResourceItem(
          label: 'Admin Area',
          iconAsset: IconConstants.adminArea,
          onTap: () {},
        ),
      ];

  // ── Lifecycle ─────────────────────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    _setCurrentDate();
    _fetchMe();
    _fetchDashboard();
  }

  // ── Private helpers ───────────────────────────────────────────────────────

  void _setCurrentDate() {
    currentDate.value = DateFormat('EEEE, dd MMMM yyyy').format(DateTime.now());
  }

  Future<void> _fetchMe() async {
    isLoadingUser.value = true;
    final result = await ApiMethods.getMe();
    if (result != null && result.success && result.data != null) {
      final AuthMeData data = result.data!;
      userName.value = data.name.isNotEmpty ? data.name : data.username;
      userTeam.value = data.team;
    }
    isLoadingUser.value = false;
  }

  Future<void> _fetchDashboard() async {
    isLoadingDashboard.value = true;
    final result = await ApiMethods.getDashboard();
    if (result != null && result.success && result.data != null) {
      final DashboardData data = result.data!;

      // Stats
      pendingTimesheets.value = data.stats.pendingTimesheets;
      submittedTimesheets.value = data.stats.submittedTimesheets;
      unreadBulletins.value = data.stats.unreadBulletins;
      vehicleChecks.value = data.stats.vehicleChecks;

      // Lists
      incidentsSummary.value = data.incidentsSummary;
      recentTimesheets.value = data.recentTimesheets;
    }
    isLoadingDashboard.value = false;
  }

  // ── Public actions ────────────────────────────────────────────────────────
  void onNotificationTap() {}

  void onSettingsTap() => Get.toNamed(Routes.MY_ACCOUNT);

  void onViewAllTasks() {}

  void onSearchTap() => Get.toNamed(Routes.SEARCH_SCREEN);
}

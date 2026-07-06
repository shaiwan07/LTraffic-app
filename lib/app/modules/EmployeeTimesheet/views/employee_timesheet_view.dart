import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/colors.dart';
import '../controllers/employee_timesheet_controller.dart';

class EmployeeTimesheetScreen extends StatelessWidget {
  const EmployeeTimesheetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(EmployeeTimesheetController());

    return Scaffold(
      backgroundColor: primaryColor,
      body: Column(
        children: [
          _buildHeader(ctrl),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: primary3Color,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildSearchBar(ctrl),
                  const SizedBox(height: 14),
                  _buildTabBar(ctrl),
                  const SizedBox(height: 10),
                  Expanded(child: _buildList(ctrl)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Blue header ─────────────────────────────────────────────────────────
  Widget _buildHeader(EmployeeTimesheetController ctrl) {
    return SafeArea(
      bottom: false,
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -20,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: primary3Color.withOpacity(0.07),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: const BoxDecoration(
                      color: primary3Color,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.chevron_left,
                        color: headingBlack, size: 24),
                  ),
                ),
                const Expanded(
                  child: Text(
                    'Employee Timesheet',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: primary3Color,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                const SizedBox(width: 42),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Search + Add button ─────────────────────────────────────────────────
  Widget _buildSearchBar(EmployeeTimesheetController ctrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: textFieldBorderColor),
              ),
              child: Obx(() => TextField(
                controller: ctrl.searchCtrl,
                style: const TextStyle(color: headingBlack, fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Search Here...',
                  hintStyle:
                  const TextStyle(color: greyColor, fontSize: 14),
                  prefixIcon: const Icon(Icons.search,
                      color: greyColor, size: 20),
                  suffixIcon: ctrl.searchQuery.value.isNotEmpty
                      ? GestureDetector(
                    onTap: ctrl.clearSearch,
                    child: const Icon(Icons.close,
                        color: greyColor, size: 18),
                  )
                      : null,
                  border: InputBorder.none,
                  contentPadding:
                  const EdgeInsets.symmetric(vertical: 13),
                ),
              )),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: ctrl.onAddTimesheet,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: primaryColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.30),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.add, color: primary3Color, size: 26),
            ),
          ),
        ],
      ),
    );
  }

  // ── Open / Closed tab ───────────────────────────────────────────────────
  Widget _buildTabBar(EmployeeTimesheetController ctrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Obx(() => Row(
        children: [
          Expanded(
            child: _tabBtn(
              label: 'Open',
              selected: ctrl.selectedTab.value == 0,
              selectedColor: statusGreen,
              onTap: () => ctrl.selectTab(0),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _tabBtn(
              label: 'Closed',
              selected: ctrl.selectedTab.value == 1,
              selectedColor: overdueRed,
              onTap: () => ctrl.selectTab(1),
            ),
          ),
        ],
      )),
    );
  }

  Widget _tabBtn({
    required String label,
    required bool selected,
    required Color selectedColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        height: 46,
        decoration: BoxDecoration(
          color: selected ? selectedColor : cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? selectedColor : textFieldBorderColor,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: selected ? primary3Color : subHeadingBlack,
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  // ── List ────────────────────────────────────────────────────────────────
  Widget _buildList(EmployeeTimesheetController ctrl) {
    return Obx(() {
      if (ctrl.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: primaryColor),
        );
      }
      final items = ctrl.filteredTimesheets;
      if (items.isEmpty) {
        return _emptyState(ctrl.selectedTab.value == 0 ? 'open' : 'closed');
      }
      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) {
          return _timesheetCard(items[i], ctrl);
        },
      );
    });
  }

  Widget _emptyState(String tab) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.description_outlined, color: greyColor, size: 56),
          const SizedBox(height: 14),
          Text(
            'No $tab timesheets found',
            style: const TextStyle(
              color: subHeadingBlack,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ── Card ────────────────────────────────────────────────────────────────
  Widget _timesheetCard(
      TimesheetModel t, EmployeeTimesheetController ctrl) {
    return Container(
      decoration: BoxDecoration(
        color: primary3Color,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: textFieldBorderColor),
        boxShadow: [
          BoxShadow(
            color: black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        child: Column(
          children: [
            // Row 1 – name + ID
            Row(
              children: [
                const Text(
                  'Operatives Name:',
                  style: TextStyle(
                    color: headingBlack,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    t.operativeName,
                    style: const TextStyle(
                      color: subHeadingBlack,
                      fontSize: 13.5,
                    ),
                  ),
                ),
                Text(
                  'ID: ${t.operativeId}',
                  style: const TextStyle(
                    color: subHeadingBlack,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),
            // Row 2 – week
            Row(
              children: [
                const Text(
                  'Week Commencing:',
                  style: TextStyle(
                    color: headingBlack,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    t.weekCommencing,
                    style: const TextStyle(
                      color: subHeadingBlack,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),
            // Row 3 – status badge
            Row(
              children: [
                const Text(
                  'Status:',
                  style: TextStyle(
                    color: headingBlack,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(width: 10),
                _statusBadge(t.status, ctrl),
              ],
            ),
            const SizedBox(height: 14),
            const Divider(height: 1, color: textFieldBorderColor),
            const SizedBox(height: 12),
            // Buttons
            Row(
              children: [
                Expanded(
                  child: _outlineBtn(
                    label: 'View Details',
                    onTap: () => ctrl.onViewDetails(t),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _solidBtn(
                    label: 'PDF Report',
                    onTap: () => ctrl.onPdfReport(t),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(
      TimesheetStatus s, EmployeeTimesheetController ctrl) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: ctrl.statusBgColor(s),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        ctrl.statusLabel(s),
        style: TextStyle(
          color: ctrl.statusTextColor(s),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _outlineBtn({
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          color: primary3Color,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: primaryColor, width: 1.4),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.w600,
            fontSize: 13.5,
          ),
        ),
      ),
    );
  }

  Widget _solidBtn({
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        decoration: BoxDecoration(
          color: welcomeSubTex,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: welcomeSubTex.withOpacity(0.25),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.picture_as_pdf_outlined,
                color: primary3Color, size: 16),
            SizedBox(width: 5),
            Text(
              'PDF Report',
              style: TextStyle(
                color: primary3Color,
                fontWeight: FontWeight.w700,
                fontSize: 13.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

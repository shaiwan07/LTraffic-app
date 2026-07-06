import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/colors.dart';
import 'controllers/employee_timesheet_controller.dart';

class EmployeeTimesheetDetailScreen extends StatelessWidget {
  final TimesheetModel timesheet;

  const EmployeeTimesheetDetailScreen({
    super.key,
    required this.timesheet,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primary3Color,
      body: Column(
        children: [
          _buildDragHandle(),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitle(),
                  _buildInfoSection(),
                  const SizedBox(height: 8),
                  _buildDayCards(),
                  const SizedBox(height: 100), // bottom padding for buttons
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomButtons(),
    );
  }

  // ── Drag handle (bottom sheet style) ─────────────────────────────────────
  Widget _buildDragHandle() {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const SizedBox(height: 10),
          Center(
            child: Container(
              width: 48,
              height: 4.5,
              decoration: BoxDecoration(
                color: greyColor.withOpacity(0.35),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 14),
        ],
      ),
    );
  }

  // ── Title ─────────────────────────────────────────────────────────────────
  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        'View Employee Timesheet Details (${timesheet.id})',
        style: const TextStyle(
          color: headingBlack,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          height: 1.3,
        ),
      ),
    );
  }

  // ── Top info rows ─────────────────────────────────────────────────────────
  Widget _buildInfoSection() {
    return Padding(
      padding: const EdgeInsets.only(top: 18, left: 20, right: 20),
      child: Column(
        children: [
          _infoRow('Operatives Name:', timesheet.operativeName),
          _divider(),
          _infoRow('Employee ID:', timesheet.operativeId.toString()),
          _divider(),
          _infoRowWithBadge('Status:', timesheet.status),
          _divider(),
          _infoRow('Week Commencing:', timesheet.weekCommencing),
          _divider(),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 160,
            child: Text(
              label,
              style: const TextStyle(
                color: headingBlack,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: subHeadingBlack,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRowWithBadge(String label, TimesheetStatus status) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          SizedBox(
            width: 160,
            child: Text(
              label,
              style: const TextStyle(
                color: headingBlack,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
          _StatusBadgeWidget(status: status),
        ],
      ),
    );
  }

  Widget _divider() => const Divider(height: 1, thickness: 1, color: textFieldBorderColor);

  // ── Day cards ─────────────────────────────────────────────────────────────
  Widget _buildDayCards() {
    // Dummy day data – replace with real model fields
    final days = [
      _DayEntry(
        day: 'Monday',
        date: '09/02/2026',
        hours: 7,
        location: '221B Baker Street, Marylebone, London',
        activity: 'Civils Installation',
        contract: 'London - Transport for London',
        accentColor: const Color(0xFF4A90D9), // blue
      ),
      _DayEntry(
        day: 'Tuesday',
        date: '09/02/2026',
        hours: 7,
        location: '221B Baker Street, Marylebone, London',
        activity: 'Civils Installation',
        contract: 'London - Transport for London',
        accentColor: const Color(0xFFE87040), // orange
      ),
      _DayEntry(
        day: 'Wednesday',
        date: '09/02/2026',
        hours: 7,
        location: '221B Baker Street, Marylebone, London',
        activity: 'Civils Installation',
        contract: 'London - Transport for London',
        accentColor: const Color(0xFF4A90D9), // blue
      ),
      _DayEntry(
        day: 'Thursday',
        date: '10/02/2026',
        hours: 7,
        location: '221B Baker Street, Marylebone, London',
        activity: 'Civils Installation',
        contract: 'London - Transport for London',
        accentColor: const Color(0xFFE87040),
      ),
      _DayEntry(
        day: 'Friday',
        date: '11/02/2026',
        hours: 7,
        location: '221B Baker Street, Marylebone, London',
        activity: 'Civils Installation',
        contract: 'London - Transport for London',
        accentColor: const Color(0xFF4A90D9),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: days.map((d) => _buildDayCard(d)).toList(),
      ),
    );
  }

  Widget _buildDayCard(_DayEntry entry) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: primary3Color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: textFieldBorderColor),
        boxShadow: [
          BoxShadow(
            color: black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Colored left border accent
              Container(width: 5, color: entry.accentColor),
              // Card content
              Expanded(
                child: Column(
                  children: [
                    // Header row – Day / Date / Hours
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
                      child: Row(
                        children: [
                          _cardLabel('Day:'),
                          const SizedBox(width: 4),
                          _cardValue(entry.day),
                          const Spacer(),
                          _cardLabel('Date:'),
                          const SizedBox(width: 4),
                          _cardValue(entry.date),
                          const Spacer(),
                          _cardLabel('Hours:'),
                          const SizedBox(width: 4),
                          _cardValue(entry.hours.toString()),
                        ],
                      ),
                    ),
                    const Divider(height: 1, thickness: 1, color: textFieldBorderColor),
                    // Detail rows
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                      child: Column(
                        children: [
                          _detailRow('Location:', entry.location),
                          const SizedBox(height: 8),
                          _detailRow('Activity:', entry.activity),
                          const SizedBox(height: 8),
                          _detailRow('Contract:', entry.contract),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cardLabel(String text) => Text(
    text,
    style: const TextStyle(
      color: headingBlack,
      fontWeight: FontWeight.w700,
      fontSize: 13,
    ),
  );

  Widget _cardValue(String text) => Text(
    text,
    style: const TextStyle(
      color: subHeadingBlack,
      fontSize: 13,
    ),
  );

  Widget _detailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: const TextStyle(
              color: headingBlack,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: subHeadingBlack,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  // ── Bottom buttons ────────────────────────────────────────────────────────
  Widget _buildBottomButtons() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      decoration: BoxDecoration(
        color: primary3Color,
        border: Border(top: BorderSide(color: textFieldBorderColor)),
        boxShadow: [
          BoxShadow(
            color: black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Close button
          Expanded(
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: primary3Color,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: primaryColor, width: 1.5),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Close',
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          // PDF Report button
          Expanded(
            child: GestureDetector(
              onTap: () {
                // trigger PDF logic
              },
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.30),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Text(
                  'PDF Report',
                  style: TextStyle(
                    color: primary3Color,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Internal helper classes ───────────────────────────────────────────────────
class _DayEntry {
  final String day;
  final String date;
  final int hours;
  final String location;
  final String activity;
  final String contract;
  final Color accentColor;

  const _DayEntry({
    required this.day,
    required this.date,
    required this.hours,
    required this.location,
    required this.activity,
    required this.contract,
    required this.accentColor,
  });
}

// ── Status badge widget (self-contained) ──────────────────────────────────────
class _StatusBadgeWidget extends StatelessWidget {
  final TimesheetStatus status;
  const _StatusBadgeWidget({required this.status});

  String get label {
    switch (status) {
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

  Color get bgColor {
    switch (status) {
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

  Color get textColor {
    switch (status) {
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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
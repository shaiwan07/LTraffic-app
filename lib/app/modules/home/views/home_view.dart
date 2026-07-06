import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../../../data/apis/api_models/dashboard_model.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(HomeController());
    final topHeight = MediaQuery.of(context).size.height * 0.20;

    return Scaffold(
      backgroundColor: primaryColor,
      body: Stack(
        children: [
          // ── Gradient header background ─────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: topHeight + 80,
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF0D5FA3), primaryColor],
                    ),
                  ),
                ),
                Positioned(
                  top: -50,
                  right: -40,
                  child: _ArcDecoration(
                    size: 200,
                    color: Colors.white.withValues(alpha: 0.06),
                  ),
                ),
                Positioned(
                  top: -20,
                  right: -70,
                  child: _ArcDecoration(
                    size: 270,
                    color: Colors.white.withValues(alpha: 0.04),
                  ),
                ),
              ],
            ),
          ),

          // ── Top Bar (greeting + icons) ─────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Obx(() => Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Avatar + greeting
                        Expanded(
                          child: Row(
                            children: [
                              // Avatar circle with first letter
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.20),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.40),
                                    width: 1.5,
                                  ),
                                ),
                                child: Center(
                                  child: controller.isLoadingUser.value
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : Text(
                                          controller.userName.value.isNotEmpty
                                              ? controller.userName.value[0]
                                                  .toUpperCase()
                                              : '?',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Hi, ${controller.userName.value.isEmpty ? '...' : controller.userName.value} ',
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const Text('🤙',
                                          style: TextStyle(fontSize: 18)),
                                    ],
                                  ),
                                  if (controller.userTeam.value.isNotEmpty)
                                    Text(
                                      controller.userTeam.value,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.white70,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Search button
                        _CircleIconButton(
                          icon: Icons.search_rounded,
                          onTap: ctrl.onSearchTap,
                        ),
                        const SizedBox(width: 8),
                        // Notification button
                        _CircleIconButton(
                          icon: Icons.notifications_none_rounded,
                          onTap: ctrl.onNotificationTap,
                        ),
                        const SizedBox(width: 8),
                        // Settings button
                        _CircleIconButton(
                          icon: Icons.settings_outlined,
                          onTap: ctrl.onSettingsTap,
                        ),
                      ],
                    )),
              ),
            ),
          ),

          // ── Date strip just below the top bar ────────────────────────────
          Positioned(
            top: MediaQuery.of(context).padding.top + 80,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Obx(() => Text(
                    ctrl.currentDate.value,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.white60,
                      fontWeight: FontWeight.w400,
                    ),
                  )),
            ),
          ),

          // ── White scrollable card (overlaps header) ───────────────────────
          Positioned(
            top: topHeight,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF4F7FB),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(36),
                  topRight: Radius.circular(36),
                ),
              ),
              child: SingleChildScrollView(
                padding: EdgeInsets.zero,
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 28),

                    // ── 4-stat cards row ───────────────────────────────────
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Obx(() {
                        if (ctrl.isLoadingDashboard.value) {
                          return _StatsShimmer();
                        }
                        return Column(
                          children: [
                            Row(
                              children: [
                                _StatCard(
                                  value: ctrl.pendingTimesheets.value.toString(),
                                  label: 'Pending\nTimesheets',
                                  icon: Icons.pending_actions_outlined,
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFF1468AB), Color(0xFF2090C8)],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                _StatCard(
                                  value: ctrl.submittedTimesheets.value.toString(),
                                  label: 'Submitted\nTimesheets',
                                  icon: Icons.check_circle_outline_rounded,
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                _StatCard(
                                  value: ctrl.unreadBulletins.value.toString(),
                                  label: 'Unread\nBulletins',
                                  icon: Icons.campaign_outlined,
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                _StatCard(
                                  value: ctrl.vehicleChecks.value.toString(),
                                  label: 'Vehicle\nChecks',
                                  icon: Icons.directions_car_outlined,
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      }),
                    ),

                    const SizedBox(height: 28),

                    // ── Employees Resource Area ────────────────────────────
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Employees Resource Area',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: headingBlack,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _ResourceGrid(items: ctrl.resourceItems),
                    ),

                    const SizedBox(height: 28),

                    // ── Incidents Summary ──────────────────────────────────
                    Obx(() {
                      if (ctrl.isLoadingDashboard.value ||
                          ctrl.incidentsSummary.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'Incidents Summary',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: headingBlack,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: _IncidentsSummaryCard(
                              items: ctrl.incidentsSummary,
                            ),
                          ),
                          const SizedBox(height: 28),
                        ],
                      );
                    }),

                    // ── Recent Timesheets ──────────────────────────────────
                    Obx(() {
                      if (ctrl.isLoadingDashboard.value ||
                          ctrl.recentTimesheets.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Recent Timesheets',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: headingBlack,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: ctrl.onViewAllTasks,
                                  child: Text(
                                    'View All',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: primaryColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          ...ctrl.recentTimesheets.map(
                            (ts) => Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                              child: _TimesheetCard(timesheet: ts),
                            ),
                          ),
                        ],
                      );
                    }),

                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// WIDGETS
// ─────────────────────────────────────────────────────────────────────────────

/// Circular icon button (search / notification / settings)
class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _CircleIconButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.20),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.30),
            width: 1,
          ),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}

/// Real-API stat card with gradient + icon
class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Gradient gradient;

  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.20),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Shimmer placeholder while dashboard loads
class _StatsShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(children: [
          _ShimmerBox(),
          const SizedBox(width: 10),
          _ShimmerBox(),
        ]),
        const SizedBox(height: 10),
        Row(children: [
          _ShimmerBox(),
          const SizedBox(width: 10),
          _ShimmerBox(),
        ]),
      ],
    );
  }
}

class _ShimmerBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}

/// 3-column resource grid
class _ResourceGrid extends StatelessWidget {
  final List<ResourceItem> items;

  const _ResourceGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    final rows = <List<ResourceItem>>[];
    for (var i = 0; i < items.length; i += 3) {
      rows.add(items.sublist(i, (i + 3).clamp(0, items.length)));
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: rows.asMap().entries.map((entry) {
          final isLast = entry.key == rows.length - 1;
          return Column(
            children: [
              Row(
                children: entry.value.asMap().entries.map((e) {
                  final isLastInRow = e.key == entry.value.length - 1;
                  return Expanded(
                    child: _ResourceCell(
                      item: e.value,
                      showRightBorder: !isLastInRow,
                    ),
                  );
                }).toList(),
              ),
              if (!isLast)
                Divider(height: 1, thickness: 1, color: Colors.grey.shade100),
            ],
          );
        }).toList(),
      ),
    );
  }
}

/// Individual resource cell
class _ResourceCell extends StatelessWidget {
  final ResourceItem item;
  final bool showRightBorder;

  const _ResourceCell({required this.item, this.showRightBorder = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
        decoration: BoxDecoration(
          border: showRightBorder
              ? Border(
                  right: BorderSide(color: Colors.grey.shade100, width: 1),
                )
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonWidgets.appIcons(
              assetName: item.iconAsset,
              height: ResponsiveSize.height(context, 35.px),
              width: ResponsiveSize.width(context, 35.px),
            ),
            const SizedBox(height: 10),
            Text(
              item.label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: primaryColor,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Incidents summary card with horizontal bar chart
class _IncidentsSummaryCard extends StatelessWidget {
  final List<IncidentSummary> items;

  const _IncidentsSummaryCard({required this.items});

  @override
  Widget build(BuildContext context) {
    final maxCount = items.fold<int>(
      0,
      (prev, e) => e.count > prev ? e.count : prev,
    );

    // Colour palette per type
    Color colorFor(String type) {
      switch (type.toLowerCase()) {
        case 'accident':
          return const Color(0xFFE53935);
        case 'customer complaint':
          return const Color(0xFFF59E0B);
        case 'customer engagement':
          return const Color(0xFF22C55E);
        case 'environmental':
          return const Color(0xFF8B5CF6);
        case 'incident':
          return const Color(0xFF1468AB);
        case 'near miss':
          return const Color(0xFFED8936);
        case 'service strike':
          return const Color(0xFFE91E63);
        default:
          return const Color(0xFF64748B);
      }
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: items.map((item) {
          final color = colorFor(item.type);
          final fraction = maxCount > 0 ? item.count / maxCount : 0.0;
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.type,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A1D23),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${item.count}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: fraction.toDouble(),
                    minHeight: 7,
                    backgroundColor: Colors.grey.shade100,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Recent timesheet card
class _TimesheetCard extends StatelessWidget {
  final RecentTimesheet timesheet;

  const _TimesheetCard({required this.timesheet});

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'submitted':
        return const Color(0xFF22C55E);
      case 'pending':
        return const Color(0xFFF59E0B);
      case 'approved':
        return const Color(0xFF1468AB);
      default:
        return const Color(0xFF64748B);
    }
  }

  Color _statusBg(String status) {
    switch (status.toLowerCase()) {
      case 'submitted':
        return const Color(0xFFDCFCE7);
      case 'pending':
        return const Color(0xFFFEF3C7);
      case 'approved':
        return const Color(0xFFDBEAFE);
      default:
        return const Color(0xFFF1F5F9);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sc = _statusColor(timesheet.status);
    final sb = _statusBg(timesheet.status);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.calendar_today_outlined,
                    color: primaryColor,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        timesheet.week,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1D23),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        timesheet.name,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF5A6175),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: sb,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    timesheet.status,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: sc,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Days list (max 3 shown)
          if (timesheet.days.isNotEmpty) ...[
            const SizedBox(height: 10),
            Divider(height: 1, thickness: 1, color: Colors.grey.shade100),
            ...timesheet.days.take(3).map((day) => Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 120,
                        child: Text(
                          day.date.length > 13
                              ? day.date.substring(0, 13)
                              : day.date,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF5A6175),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          day.activity.isNotEmpty ? day.activity : '-',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF1A1D23),
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '${day.hours}h',
                        style: TextStyle(
                          fontSize: 11,
                          color: primaryColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                )),
            if (timesheet.days.length > 3)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Text(
                  '+${timesheet.days.length - 3} more days',
                  style: TextStyle(
                    fontSize: 11,
                    color: primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )
            else
              const SizedBox(height: 6),
          ] else
            const SizedBox(height: 14),
        ],
      ),
    );
  }
}

/// Decorative arc for header background
class _ArcDecoration extends StatelessWidget {
  final double size;
  final Color color;

  const _ArcDecoration({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: size * 0.22),
      ),
    );
  }
}
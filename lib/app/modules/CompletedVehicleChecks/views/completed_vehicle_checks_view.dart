import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/colors.dart';
import '../../../data/apis/api_models/vehicle_model.dart';
import '../controllers/completed_vehicle_checks_controller.dart';


class CompletedVehicleChecksView
    extends GetView<CompletedVehicleChecksController> {
  const CompletedVehicleChecksView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CompletedVehicleChecksController());
    final topHeight = MediaQuery.of(context).size.height * 0.16;

    return Scaffold(
      backgroundColor: primaryColor,
      body: Stack(
        children: [
          // ── Blue gradient header ───────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: topHeight + 60,
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [primaryColor, primaryColor],
                    ),
                  ),
                ),
                Positioned(
                  top: -50,
                  right: -40,
                  child: _arc(200, Colors.white.withOpacity(0.06)),
                ),
                Positioned(
                  top: -20,
                  right: -70,
                  child: _arc(270, Colors.white.withOpacity(0.04)),
                ),
              ],
            ),
          ),

          // ── App bar ───────────────────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        height: 46,
                        width: 46,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF5F4F8),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 14,
                          color: Color(0xFF252B5C),
                        ),
                      ),
                    ),
                    const Spacer(),
                    const Text(
                      'Completed Vehicle Checks',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 46),
                  ],
                ),
              ),
            ),
          ),

          // ── White rounded content card ─────────────────────────────────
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
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // ── Search bar + Add button ───────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        // Search field
                        Expanded(
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: controller.searchCtrl,
                              style: const TextStyle(
                                  fontSize: 14, color: headingBlack),
                              decoration: InputDecoration(
                                hintText: 'Search Here...',
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade400,
                                ),
                                prefixIcon: Icon(
                                  Icons.search_rounded,
                                  color: Colors.grey.shade400,
                                  size: 22,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Add button
                        GestureDetector(
                          onTap: controller.onAddTap,
                          child: Container(
                            height: 50,
                            width: 50,
                            decoration: const BoxDecoration(
                              color: primaryColor,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 26,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Vehicle check list ────────────────────────────────
                  Expanded(
                    child: Obx(() {
                      if (controller.isLoading.value) {
                        return const Center(
                          child: CircularProgressIndicator(color: primaryColor),
                        );
                      }
                      
                      final list = controller.filteredChecks;
                      if (list.isEmpty) {
                        return const Center(
                          child: Text(
                            'No records found.',
                            style: TextStyle(
                              fontSize: 14,
                              color: subHeadingBlack,
                            ),
                          ),
                        );
                      }
                      return ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 30),
                        itemCount: list.length,
                        separatorBuilder: (_, __) =>
                        const SizedBox(height: 12),
                        itemBuilder: (ctx, i) => _VehicleCheckCard(
                          check: list[i],
                          ctrl: controller,
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _arc(double size, Color color) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: color, width: size * 0.22),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Vehicle check list card
// ─────────────────────────────────────────────────────────────────────────────
class _VehicleCheckCard extends StatelessWidget {
  final VehicleModel check;
  final CompletedVehicleChecksController ctrl;

  const _VehicleCheckCard({required this.check, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top info row ──────────────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left labels column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _InfoRow(
                        label: 'Drivers Name:', value: check.drivername),
                    const SizedBox(height: 6),
                    _InfoRow(label: 'Vehicle Reg:', value: check.vehiclereg),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Text(
                          'Condition:  ',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: primaryColor,
                          ),
                        ),
                        _ConditionBadge(condition: check.vehiclecondition),
                      ],
                    ),
                  ],
                ),
              ),

              // ID chip
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                child: Text(
                  'ID: ${check.id}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: subHeadingBlack,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(height: 1, thickness: 1, color: Colors.grey.shade100),
          const SizedBox(height: 14),

          // ── Action buttons ────────────────────────────────────────────
          Row(
            children: [
              // View Details — outlined
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: OutlinedButton(
                    onPressed: () => ctrl.showDetails(context, check),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryColor,
                      side:
                      const BorderSide(color: primaryColor, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'View Details',
                      style: TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // PDF Report — filled
              Expanded(
                child: SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () => ctrl.onPdfReport(check),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'PDF Report',
                      style: TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Inline label + value row ──────────────────────────────────────────────────
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$label  ',
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: primaryColor,
          ),
        ),
        Flexible(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: headingBlack,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

// ── Condition badge (shared between card and bottom sheet) ────────────────────
class _ConditionBadge extends StatelessWidget {
  final String condition;
  const _ConditionBadge({required this.condition});

  @override
  Widget build(BuildContext context) {
    Color bg;
    switch (condition.toLowerCase()) {
      case 'good':
        bg = const Color(0xFF2ECC71);
        break;
      case 'average':
        bg = const Color(0xFFF39C12);
        break;
      case 'poor':
        bg = const Color(0xFFE74C3C);
        break;
      default:
        bg = const Color(0xFF2ECC71);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        condition,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}
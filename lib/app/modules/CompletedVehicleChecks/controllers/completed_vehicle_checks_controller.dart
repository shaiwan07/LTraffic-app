import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ltraffic_app/app/routes/app_pages.dart';
import '../../../data/apis/api_methods/api_methods.dart';
import '../../../data/apis/api_models/vehicle_model.dart';

// ── Controller ────────────────────────────────────────────────────────────────
class CompletedVehicleChecksController extends GetxController {
  final searchCtrl = TextEditingController();
  final searchQuery = ''.obs;

  final allChecks = <VehicleModel>[].obs;
  final isLoading = false.obs;

  Timer? _debounce;

  List<VehicleModel> get filteredChecks => allChecks;

  @override
  void onInit() {
    super.onInit();
    searchCtrl.addListener(() {
      searchQuery.value = searchCtrl.text;
      if (_debounce?.isActive ?? false) _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 500), () {
        fetchVehicles();
      });
    });

    fetchVehicles();
  }

  Future<void> fetchVehicles() async {
    isLoading.value = true;
    try {
      final q = searchQuery.value.trim();
      VehiclesResponseModel? response;
      if (q.isEmpty) {
        response = await ApiMethods.getMyVehicles(page: 1, limit: 100);
      } else {
        response = await ApiMethods.getVehicles(search: q, page: 1, limit: 100);
      }
      if (response != null && response.success) {
        allChecks.value = response.data;
      } else {
        allChecks.clear();
      }
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    searchCtrl.dispose();
    _debounce?.cancel();
    super.onClose();
  }

  void onAddTap() {
   Get.toNamed(Routes.ADD_VEHICLE);
  }

  void onPdfReport(VehicleModel check) {
    // TODO: generate or open PDF report
    Get.snackbar(
      'PDF Report',
      'Generating report for ID: ${check.id}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFFE8F5E9),
      colorText: const Color(0xFF2E7D32),
      margin: const EdgeInsets.all(16),
    );
  }

  void showDetails(BuildContext context, VehicleModel check) async {
    // Show loading while fetching id-wise details
    Get.dialog(
      const Center(child: CircularProgressIndicator(color: Color(0xFF1468AB))),
      barrierDismissible: false,
    );

    final response = await ApiMethods.getVehicleById(check.id);
    Get.back(); // Close loading dialog

    if (response != null && response.success && response.data != null) {
      final detailCheck = response.data!;
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => _DetailsBottomSheet(check: detailCheck, ctrl: this),
      );
    } else {
      Get.snackbar(
        'Error',
        'Could not fetch details for ID: ${check.id}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFFEBEB),
        colorText: const Color(0xFFE53E3E),
        margin: const EdgeInsets.all(16),
      );
    }
  }
}

// ── Bottom Sheet Widget ────────────────────────────────────────────────────────
class _DetailsBottomSheet extends StatelessWidget {
  final VehicleModel check;
  final CompletedVehicleChecksController ctrl;

  const _DetailsBottomSheet({required this.check, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(28),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          const SizedBox(height: 12),
          Container(
            width: 48,
            height: 5,
            decoration: BoxDecoration(
              color: const Color(0xFFD1D5DB),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 18),

          // Title
          Text(
            'View Full Details (${check.id})',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 16),

          // Detail rows
          _DetailRow(label: 'Drivers Name:', value: check.drivername),
          _DetailRow(label: 'Vehicle Reg:', value: check.vehiclereg),
          _DetailRow(
            label: 'Condition:',
            isCondition: true,
            condition: check.vehiclecondition,
          ),
          _DetailRow(
              label: 'Vehicle Mileage:',
              value: check.mileage.toString()),
          _DetailRow(label: 'Inspection Date:', value: check.arrivalDatetime),
          _DetailRow(
              label: 'Vehicle Safe to Drive?:',
              value: check.safe),
          _DetailRow(
              label: 'Defects/Damages?:', value: check.report),

          // Bottom buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 54,
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF1468AB),
                        side: const BorderSide(
                            color: Color(0xFF1468AB), width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Close',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: SizedBox(
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        ctrl.onPdfReport(check);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1468AB),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'PDF Report',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Single detail row inside bottom sheet ─────────────────────────────────────
class _DetailRow extends StatelessWidget {
  final String label;
  final String? value;
  final bool isCondition;
  final String? condition;

  const _DetailRow({
    required this.label,
    this.value,
    this.isCondition = false,
    this.condition,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 160,
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1468AB),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (isCondition)
                _ConditionBadge(condition: condition ?? '')
              else
                Expanded(
                  child: Text(
                    value ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF374151),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Divider(
          height: 1,
          thickness: 1,
          color: Colors.grey.shade100,
          indent: 20,
          endIndent: 20,
        ),
      ],
    );
  }
}

// ── Condition colour badge ─────────────────────────────────────────────────────
class _ConditionBadge extends StatelessWidget {
  final String condition;
  const _ConditionBadge({required this.condition});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color text;
    switch (condition.toLowerCase()) {
      case 'good':
        bg = const Color(0xFF2ECC71);
        text = Colors.white;
        break;
      case 'average':
        bg = const Color(0xFFF39C12);
        text = Colors.white;
        break;
      case 'poor':
        bg = const Color(0xFFE74C3C);
        text = Colors.white;
        break;
      default:
        bg = const Color(0xFF2ECC71);
        text = Colors.white;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        condition,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: text,
        ),
      ),
    );
  }
}
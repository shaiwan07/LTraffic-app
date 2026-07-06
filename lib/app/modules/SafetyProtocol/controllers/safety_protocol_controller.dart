import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ltraffic_app/app/data/apis/api_methods/api_methods.dart';
import 'package:ltraffic_app/app/data/apis/api_models/bulletin_model.dart';
import 'package:ltraffic_app/app/routes/app_pages.dart';

class SafetyProtocolController extends GetxController {
  // ── List state ─────────────────────────────────────────────────────────────
  final isLoading = false.obs;
  final bulletins = <BulletinModel>[].obs;
  final listError = ''.obs;

  // ── Detail state ───────────────────────────────────────────────────────────
  final isDetailLoading = false.obs;
  final selectedBulletin = Rxn<BulletinModel>();
  final detailError = ''.obs;

  // ── Acknowledge state ──────────────────────────────────────────────────────
  final isAcknowledging = false.obs;
  final isAcknowledged = false.obs;
  final acknowledgeMessage = ''.obs;

  // ── View mode ──────────────────────────────────────────────────────────────
  /// true = showing bulletin detail; false = showing list
  final showDetail = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await fetchBulletins();
  }

  @override
  void onReady() => super.onReady();

  @override
  void onClose() => super.onClose();

  // ── API: GET /api/bulletins ────────────────────────────────────────────────
  Future<void> fetchBulletins() async {
    isLoading.value = true;
    listError.value = '';
    try {
      final result = await ApiMethods.getBulletins();
      if (result != null && result.success) {
        bulletins.assignAll(result.data);
      } else {
        listError.value = 'Failed to load bulletins.';
      }
    } catch (e) {
      listError.value = 'Error: $e';
    } finally {
      isLoading.value = false;
    }
  }

  // ── API: GET /api/bulletins/{id} ───────────────────────────────────────────
  Future<void> fetchBulletinById(int id) async {
    isDetailLoading.value = true;
    detailError.value = '';
    isAcknowledged.value = false;
    acknowledgeMessage.value = '';
    showDetail.value = true;
    try {
      final result = await ApiMethods.getBulletinById(id);
      if (result != null && result.success) {
        selectedBulletin.value = result.data;
        // Pre-fill the checkbox if already read/acknowledged
        isAcknowledged.value = result.data?.isRead ?? false;
      } else {
        detailError.value = 'Failed to load bulletin detail.';
      }
    } catch (e) {
      detailError.value = 'Error: $e';
    } finally {
      isDetailLoading.value = false;
    }
  }

  // ── API: POST /api/bulletins/{id}/acknowledge ──────────────────────────────
  Future<void> acknowledgeCurrentBulletin() async {
    final id = selectedBulletin.value?.id;
    if (id == null) return;

    isAcknowledging.value = true;
    try {
      final result = await ApiMethods.acknowledgeBulletin(id);
      if (result != null && result.success) {
        acknowledgeMessage.value = result.message;
        isAcknowledged.value = true;
        Get.snackbar(
          'Acknowledged',
          result.message.isNotEmpty ? result.message : 'Bulletin acknowledged successfully.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFDCFCE7),
          colorText: const Color(0xFF166534),
          margin: const EdgeInsets.all(16),
          icon: const Icon(Icons.check_circle, color: Color(0xFF166534)),
        );
        // Refresh list so isRead badge updates
        fetchBulletins();
      } else {
        Get.snackbar(
          'Failed',
          'Could not acknowledge bulletin.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFFEE2E2),
          colorText: const Color(0xFF991B1B),
          margin: const EdgeInsets.all(16),
        );
      }
    } catch (e) {
      Get.snackbar('Error', '$e',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16));
    } finally {
      isAcknowledging.value = false;
    }
  }

  // ── Continue button (after acknowledgment) ─────────────────────────────────
  void onContinue() {
    if (!isAcknowledged.value) {
      Get.snackbar(
        'Acknowledgment Required',
        'Please acknowledge this bulletin before continuing.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade800,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    Get.toNamed(Routes.HOME);
  }

  /// Go back from detail to list
  void backToList() {
    showDetail.value = false;
    selectedBulletin.value = null;
    isAcknowledged.value = false;
    acknowledgeMessage.value = '';
  }
}

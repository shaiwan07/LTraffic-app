import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/colors.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  MODEL
// ─────────────────────────────────────────────────────────────────────────────
class PolicyDocumentModel {
  final int id;
  final String highwayCode;
  final String policyLink;
  final String latestUpdate;
  final String version;
  final String pdfUrl;

  const PolicyDocumentModel({
    required this.id,
    required this.highwayCode,
    required this.policyLink,
    required this.latestUpdate,
    required this.version,
    required this.pdfUrl,
  });
}

// ─────────────────────────────────────────────────────────────────────────────
//  CONTROLLER
// ─────────────────────────────────────────────────────────────────────────────
class PolicyDocumentsController extends GetxController {
  final searchCtrl = TextEditingController();
  final searchQuery = ''.obs;
  final isLoading = false.obs;

  final RxList<PolicyDocumentModel> allDocuments =
      <PolicyDocumentModel>[].obs;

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
    Future.delayed(const Duration(milliseconds: 500), () {
      allDocuments.assignAll([
        const PolicyDocumentModel(
          id: 1,
          highwayCode: 'LTPY001',
          policyLink: 'Highway Code',
          latestUpdate: '10/04/2025',
          version: '5.0',
          pdfUrl: 'https://example.com/docs/ltpy001.pdf',
        ),
        const PolicyDocumentModel(
          id: 2,
          highwayCode: 'LTPY002',
          policyLink: 'Highway Code',
          latestUpdate: '10/04/2025',
          version: '5.0',
          pdfUrl: 'https://example.com/docs/ltpy002.pdf',
        ),
        const PolicyDocumentModel(
          id: 3,
          highwayCode: 'LTPY003',
          policyLink: 'Highway Code',
          latestUpdate: '10/04/2025',
          version: '5.0',
          pdfUrl: 'https://example.com/docs/ltpy003.pdf',
        ),
        const PolicyDocumentModel(
          id: 4,
          highwayCode: 'LTPY004',
          policyLink: 'Safety at Work Policy',
          latestUpdate: '15/03/2025',
          version: '3.2',
          pdfUrl: 'https://example.com/docs/ltpy004.pdf',
        ),
        const PolicyDocumentModel(
          id: 5,
          highwayCode: 'LTPY005',
          policyLink: 'Environmental Policy',
          latestUpdate: '01/02/2025',
          version: '2.1',
          pdfUrl: 'https://example.com/docs/ltpy005.pdf',
        ),
        const PolicyDocumentModel(
          id: 6,
          highwayCode: 'LTPY006',
          policyLink: 'Quality Management Policy',
          latestUpdate: '20/01/2025',
          version: '4.0',
          pdfUrl: 'https://example.com/docs/ltpy006.pdf',
        ),
      ]);
      isLoading.value = false;
    });
  }

  List<PolicyDocumentModel> get filteredDocuments {
    final q = searchQuery.value.toLowerCase().trim();
    if (q.isEmpty) return allDocuments;
    return allDocuments.where((doc) {
      return doc.highwayCode.toLowerCase().contains(q) ||
          doc.policyLink.toLowerCase().contains(q) ||
          doc.latestUpdate.toLowerCase().contains(q) ||
          doc.version.toLowerCase().contains(q);
    }).toList();
  }

  void clearSearch() {
    searchCtrl.clear();
    searchQuery.value = '';
  }

  void onViewPdf(PolicyDocumentModel doc) {
    // TODO: Open PDF viewer or launch URL
    Get.snackbar(
      'View PDF',
      'Opening: ${doc.policyLink}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: primaryColor,
      colorText: primary3Color,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }
}
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../common/colors.dart';
import '../controllers/method_statement_documents_controller.dart';

class MethodStatementDocumentsView
    extends GetView<MethodStatementDocumentsController> {
  const MethodStatementDocumentsView({super.key});
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(MethodStatementDocumentsController());

    return Scaffold(
      backgroundColor: primaryColor,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF5F6FA),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  _buildSearchBar(ctrl),
                  const SizedBox(height: 12),
                  Expanded(child: _buildList(ctrl)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Blue header ───────────────────────────────────────────────────────────
  Widget _buildHeader() {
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
                    child: const Icon(
                      Icons.chevron_left,
                      color: headingBlack,
                      size: 26,
                    ),
                  ),
                ),
                const Expanded(
                  child: Text(
                    'Method Statement Documents',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: primary3Color,
                      fontSize: 16,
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

  // ── Search bar ────────────────────────────────────────────────────────────
  Widget _buildSearchBar(MethodStatementDocumentsController ctrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 50,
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
        child: Obx(() => TextField(
          controller: ctrl.searchCtrl,
          style: const TextStyle(color: headingBlack, fontSize: 14),
          decoration: InputDecoration(
            hintText: 'Search Here...',
            hintStyle:
            const TextStyle(color: greyColor, fontSize: 14),
            prefixIcon:
            const Icon(Icons.search, color: greyColor, size: 20),
            suffixIcon: ctrl.searchQuery.value.isNotEmpty
                ? GestureDetector(
              onTap: ctrl.clearSearch,
              child: const Icon(Icons.close,
                  color: greyColor, size: 18),
            )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
          ),
        )),
      ),
    );
  }

  // ── List ──────────────────────────────────────────────────────────────────
  Widget _buildList(MethodStatementDocumentsController ctrl) {
    return Obx(() {
      if (ctrl.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: primaryColor),
        );
      }

      final docs = ctrl.filteredDocuments;

      if (docs.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.description_outlined, color: greyColor, size: 56),
              const SizedBox(height: 14),
              const Text(
                'No documents found',
                style: TextStyle(
                  color: subHeadingBlack,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      }

      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        itemCount: docs.length,
        physics: const BouncingScrollPhysics(),
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) => _policyCard(docs[i], ctrl),
      );
    });
  }

  // ── Card ──────────────────────────────────────────────────────────────────
  Widget _policyCard(
      PolicyDocumentModel doc, MethodStatementDocumentsController ctrl) {
    return Container(
      decoration: BoxDecoration(
        color: primary3Color,
        borderRadius: BorderRadius.circular(16),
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
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1 – HighwayCode + version
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _label('HighwayCode:'),
                const SizedBox(width: 8),
                Expanded(
                  child: _value(doc.highwayCode),
                ),
                Text(
                  'v: ${doc.version}',
                  style: const TextStyle(
                    color: subHeadingBlack,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row 2 – Policy Link
            Row(
              children: [
                _label('Policy Link:'),
                const SizedBox(width: 8),
                Expanded(child: _value(doc.policyLink)),
              ],
            ),
            const SizedBox(height: 8),

            // Row 3 – Latest Update
            Row(
              children: [
                _label('Latest Update:'),
                const SizedBox(width: 8),
                Expanded(child: _value(doc.latestUpdate)),
              ],
            ),
            const SizedBox(height: 14),

            // View PDF button
            GestureDetector(
              onTap: () => ctrl.onViewPdf(doc),
              child: Container(
                height: 48,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.28),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Text(
                  'View PDF',
                  style: TextStyle(
                    color: primary3Color,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: welcomeSubTex,
        fontWeight: FontWeight.w700,
        fontSize: 13.5,
      ),
    );
  }

  Widget _value(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: subHeadingBlack,
        fontSize: 13.5,
      ),
    );
  }
}

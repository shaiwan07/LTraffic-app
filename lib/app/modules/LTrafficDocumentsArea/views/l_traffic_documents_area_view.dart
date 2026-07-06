import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../controllers/l_traffic_documents_area_controller.dart';

class LTrafficDocumentsAreaView
    extends GetView<LTrafficDocumentsAreaController> {
  const LTrafficDocumentsAreaView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LTrafficDocumentsAreaController());

    return Scaffold(
      backgroundColor: primaryColor,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: primary3Color,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: _buildGrid(context),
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
          // Decorative circle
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
                    'LTraffic Documents Area',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: primary3Color,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                const SizedBox(width: 42), // balance back button
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Grid ──────────────────────────────────────────────────────────────────
  Widget _buildGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: controller.items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.0,
        ),
        itemBuilder: (context, index) {
          final item = controller.items[index];
          return _DocumentCard(
            item: item,
            context: context,
            onTap: () => controller.onItemTap(item),
          );
        },
      ),
    );
  }
}

// ── Card widget ───────────────────────────────────────────────────────────────
class _DocumentCard extends StatelessWidget {
  final DocumentAreaItem item;
  final BuildContext context;
  final VoidCallback onTap;

  const _DocumentCard({
    required this.item,
    required this.context,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonWidgets.appIcons(
              assetName: item.iconAsset,
              height: ResponsiveSize.height(context, 35.px),
              width: ResponsiveSize.width(context, 35.px),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(
                item.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: textColorPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
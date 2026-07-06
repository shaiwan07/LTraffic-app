import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../common/colors.dart';
import '../../../common/common_widgets.dart';
import '../../../common/responsive_size.dart';
import '../controllers/l_traffic_project_wildanet_controller.dart';

class LTrafficProjectWildanetView
    extends GetView<LTrafficProjectWildanetController> {
  const LTrafficProjectWildanetView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LTrafficProjectWildanetController());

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
              child: _buildMenuList(context),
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
                    'LTraffic Project Wildanet',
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

  // ── Menu list ─────────────────────────────────────────────────────────────
  Widget _buildMenuList(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      physics: const BouncingScrollPhysics(),
      itemCount: controller.menuItems.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) {
        final item = controller.menuItems[i];
        return _MenuRowCard(
          item: item,
          context: context,
          onTap: () => controller.onMenuItemTap(item),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  MENU ROW CARD
// ─────────────────────────────────────────────────────────────────────────────
class _MenuRowCard extends StatelessWidget {
  final ProjectMenuItemModel item;
  final BuildContext context;
  final VoidCallback onTap;

  const _MenuRowCard({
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              // Icon
              CommonWidgets.appIcons(
                assetName: item.iconAsset,
                height: ResponsiveSize.height(context, 35.px),
                width: ResponsiveSize.width(context, 35.px),
              ),
              const SizedBox(width: 14),

              // Title
              Expanded(
                child: Text(
                  item.title,
                  style: const TextStyle(
                    color: textColorPrimary,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              // Badge (count circle) — only if badgeCount != null
              if (item.badgeCount != null) ...[
                const SizedBox(width: 10),
                Container(
                  constraints: const BoxConstraints(minWidth: 32),
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: const BoxDecoration(
                    color: primaryColor,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    item.badgeCount! > 99
                        ? '99+'
                        : item.badgeCount.toString(),
                    style: const TextStyle(
                      color: primary3Color,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],

              // Chevron
              Icon(
                Icons.chevron_right,
                color: item.badgeCount != null ? greyColor : greyColor,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
 
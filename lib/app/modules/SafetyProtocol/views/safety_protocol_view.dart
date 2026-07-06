import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ltraffic_app/app/data/apis/api_models/bulletin_model.dart';

import '../../../common/colors.dart';
import '../controllers/safety_protocol_controller.dart';

class SafetyProtocolView extends GetView<SafetyProtocolController> {
  const SafetyProtocolView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final topHeight = size.height * 0.14;

    return Scaffold(
      backgroundColor: primaryColor,
      body: Obx(() {
        final inDetail = controller.showDetail.value;
        return Stack(
          children: [
            // ── Blue header ────────────────────────────────────────────────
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
                        colors: [primaryColor, primaryLiteColor],
                      ),
                    ),
                  ),
                  Positioned(
                    top: -40,
                    right: -30,
                    child: _ArcDecoration(
                      size: 180,
                      color: Colors.white.withOpacity(0.06),
                    ),
                  ),
                  Positioned(
                    top: -20,
                    right: -50,
                    child: _ArcDecoration(
                      size: 240,
                      color: Colors.white.withOpacity(0.04),
                    ),
                  ),
                ],
              ),
            ),

            // ── App bar row ────────────────────────────────────────────────
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (inDetail) {
                            controller.backToList();
                          } else {
                            Get.back();
                          }
                        },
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
                      Text(
                        inDetail ? 'Bulletin Detail' : 'Safety Protocol',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
                      // Refresh only on list screen
                      if (!inDetail)
                        GestureDetector(
                          onTap: controller.fetchBulletins,
                          child: Container(
                            height: 46,
                            width: 46,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF5F4F8),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.refresh_rounded,
                              size: 20,
                              color: Color(0xFF252B5C),
                            ),
                          ),
                        )
                      else
                        const SizedBox(width: 46),
                    ],
                  ),
                ),
              ),
            ),

            // ── White content card ─────────────────────────────────────────
            Positioned(
              top: topHeight + 20,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(36),
                    topRight: Radius.circular(36),
                  ),
                ),
                child: inDetail
                    ? _BulletinDetailBody(controller: controller)
                    : _BulletinListBody(controller: controller),
              ),
            ),
          ],
        );
      }),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LIST BODY
// ─────────────────────────────────────────────────────────────────────────────

class _BulletinListBody extends StatelessWidget {
  final SafetyProtocolController controller;
  const _BulletinListBody({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: primaryColor),
        );
      }
      if (controller.listError.value.isNotEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, color: statusRed, size: 48),
                const SizedBox(height: 12),
                Text(
                  controller.listError.value,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: subHeadingBlack, fontSize: 14),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: controller.fetchBulletins,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
      if (controller.bulletins.isEmpty) {
        return const Center(
          child: Text(
            'No bulletins found.',
            style: TextStyle(color: subHeadingBlack, fontSize: 15),
          ),
        );
      }
      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
        itemCount: controller.bulletins.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (_, i) =>
            _BulletinCard(bulletin: controller.bulletins[i], controller: controller),
      );
    });
  }
}

class _BulletinCard extends StatelessWidget {
  final BulletinModel bulletin;
  final SafetyProtocolController controller;

  const _BulletinCard({required this.bulletin, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isNew = bulletin.newStatus == '1' || bulletin.newStatus == 'true';
    return GestureDetector(
      onTap: () => controller.fetchBulletinById(bulletin.id),
      child: Container(
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cardBorder, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Bulletin image / icon ──────────────────────────────
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: bulletin.imageUrl.isNotEmpty
                    ? Image.network(
                        bulletin.imageUrl,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _PlaceholderIcon(),
                      )
                    : _PlaceholderIcon(),
              ),
              const SizedBox(width: 14),

              // ── Text section ───────────────────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            bulletin.title,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: headingBlack,
                            ),
                          ),
                        ),
                        if (isNew)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: statusAmberBg,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'NEW',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: statusAmber,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Ref: ${bulletin.ref}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: subHeadingBlack,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      bulletin.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: subHeadingBlack,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined,
                            size: 11, color: greyColor),
                        const SizedBox(width: 4),
                        Text(
                          bulletin.arrivalDatetime,
                          style: const TextStyle(
                            fontSize: 11,
                            color: greyColor,
                          ),
                        ),
                        const Spacer(),
                        // Read badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: bulletin.isRead
                                ? statusGreenBg
                                : statusRedBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            bulletin.isRead ? 'Read' : 'Unread',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: bulletin.isRead
                                  ? statusGreen
                                  : statusRed,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right_rounded,
                  color: greyColor, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlaceholderIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: liteBlue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.shield_outlined, color: primaryColor, size: 28),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DETAIL BODY
// ─────────────────────────────────────────────────────────────────────────────

class _BulletinDetailBody extends StatelessWidget {
  final SafetyProtocolController controller;
  const _BulletinDetailBody({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isDetailLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: primaryColor),
        );
      }
      if (controller.detailError.value.isNotEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, color: statusRed, size: 48),
                const SizedBox(height: 12),
                Text(controller.detailError.value,
                    textAlign: TextAlign.center,
                    style:
                        const TextStyle(color: subHeadingBlack, fontSize: 14)),
              ],
            ),
          ),
        );
      }
      final b = controller.selectedBulletin.value;
      if (b == null) return const SizedBox.shrink();

      return Column(
        children: [
          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Bulletin image ───────────────────────────────────────
                  if (b.imageUrl.isNotEmpty)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        b.imageUrl,
                        width: double.infinity,
                        height: 180,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                      ),
                    ),
                  if (b.imageUrl.isNotEmpty) const SizedBox(height: 18),

                  // ── Title ────────────────────────────────────────────────
                  Text(
                    b.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // ── Info chips row ───────────────────────────────────────
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      _InfoChip(
                        icon: Icons.tag,
                        label: 'ID: ${b.id}',
                      ),
                      _InfoChip(
                        icon: Icons.numbers,
                        label: 'Ref: ${b.ref}',
                      ),
                      _InfoChip(
                        icon: b.isRead
                            ? Icons.check_circle_outline
                            : Icons.radio_button_unchecked,
                        label: b.isRead ? 'Read' : 'Unread',
                        color: b.isRead ? statusGreen : statusRed,
                        bg: b.isRead ? statusGreenBg : statusRedBg,
                      ),
                      if (b.newStatus == '1' || b.newStatus == 'true')
                        _InfoChip(
                          icon: Icons.fiber_new_outlined,
                          label: 'New',
                          color: statusAmber,
                          bg: statusAmberBg,
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // ── Arrival datetime ─────────────────────────────────────
                  _DetailRow(
                    icon: Icons.calendar_today_outlined,
                    label: 'Arrival Date',
                    value: b.arrivalDatetime,
                  ),
                  const SizedBox(height: 10),

                  // ── Read by ──────────────────────────────────────────────
                  if (b.readby.isNotEmpty) ...[
                    _DetailRow(
                      icon: Icons.people_outline,
                      label: 'Read by',
                      value: b.readby,
                    ),
                    const SizedBox(height: 10),
                  ],

                  // ── Download URL ─────────────────────────────────────────
                  if (b.downloadUrl.isNotEmpty) ...[
                    _DetailRow(
                      icon: Icons.download_outlined,
                      label: 'Download',
                      value: b.downloadUrl,
                      isLink: true,
                    ),
                    const SizedBox(height: 10),
                  ],

                  const Divider(height: 28, color: Color(0xFFE5E7EB)),

                  // ── Description ──────────────────────────────────────────
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    b.description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF374151),
                      height: 1.55,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Acknowledge message (after success) ──────────────────
                  Obx(() {
                    final msg = controller.acknowledgeMessage.value;
                    if (msg.isEmpty) return const SizedBox.shrink();
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: statusGreenBg,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: statusGreen, width: 1),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle,
                              color: statusGreen, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              msg,
                              style: const TextStyle(
                                color: Color(0xFF166534),
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  // ── Warning banner ───────────────────────────────────────
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: liteBlue,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFBFDBFE),
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('⚠️', style: TextStyle(fontSize: 16)),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'This bulletin requires your acknowledgment before you can proceed.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF374151),
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Checkbox ─────────────────────────────────────────────
                  Obx(
                    () => GestureDetector(
                      onTap: () {
                        if (!controller.isAcknowledged.value) {
                          controller.isAcknowledged.value = true;
                        }
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 20,
                            width: 20,
                            child: Checkbox(
                              value: controller.isAcknowledged.value,
                              onChanged: (v) =>
                                  controller.isAcknowledged.value = v!,
                              activeColor: primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              side: const BorderSide(
                                color: Color(0xFFD1D5DB),
                                width: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'I have read and understood this bulletin. I acknowledge that I must comply with all safety protocols and procedures outlined above.',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF374151),
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),

          // ── Bottom buttons ─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
            child: Obx(() {
              final acknowledged = controller.isAcknowledged.value;
              final acknowledging = controller.isAcknowledging.value;
              return Column(
                children: [
                  // Acknowledge API button (only if not yet acknowledged via API)
                  if (!acknowledged || controller.acknowledgeMessage.value.isEmpty)
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton.icon(
                        onPressed: acknowledging
                            ? null
                            : controller.acknowledgeCurrentBulletin,
                        icon: acknowledging
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: primaryColor,
                                ),
                              )
                            : const Icon(Icons.done_all, size: 18),
                        label: Text(
                          acknowledging
                              ? 'Submitting…'
                              : 'Acknowledge Bulletin',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: primaryColor,
                          side: const BorderSide(color: primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  if (!acknowledged || controller.acknowledgeMessage.value.isEmpty)
                    const SizedBox(height: 10),

                  // Continue button
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: controller.onContinue,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      );
    });
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared helpers
// ─────────────────────────────────────────────────────────────────────────────

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color bg;

  const _InfoChip({
    required this.icon,
    required this.label,
    this.color = primaryColor,
    this.bg = liteBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isLink;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isLink = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: greyColor),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: subHeadingBlack,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 13,
              color: isLink ? primaryColor : const Color(0xFF374151),
              decoration: isLink ? TextDecoration.underline : null,
            ),
          ),
        ),
      ],
    );
  }
}

/// Decorative circle arc used in header background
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

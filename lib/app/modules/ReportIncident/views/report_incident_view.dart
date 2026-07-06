import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../common/colors.dart';
import '../controllers/report_incident_controller.dart';

class ReportIncidentView extends GetView<ReportIncidentController> {
  const ReportIncidentView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ReportIncidentController());
    final topHeight = MediaQuery.of(context).size.height * 0.16;

    return Scaffold(
      backgroundColor: primaryColor,
      body: Stack(
        children: [
          // ── Blue header ─────────────────────────────────────────────────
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

          // ── App bar ─────────────────────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: controller.goBack,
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
                      'Report An Incident',
                      style: TextStyle(
                        fontSize: 18,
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

          // ── White card ──────────────────────────────────────────────────
          Positioned(
            top: topHeight,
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
              child: Column(
                children: [
                  // ── Header: title + step + progress ──────────────────
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                    child: Column(
                      children: [
                        Text(
                          'Accident, Incident, Near Miss and\nEnvironmental Reporting',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: primaryColor,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Obx(
                          () => Text(
                            '${controller.currentStep.value}/8 Steps',
                            style: const TextStyle(
                              fontSize: 13,
                              color: subHeadingBlack,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Animated progress bar
                        Obx(
                          () => ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: controller.animatedProgress.value,
                              minHeight: 7,
                              backgroundColor: const Color(0xFFE5E7EB),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Divider(color: Colors.grey.shade200, thickness: 1),

                  // ── Step content ─────────────────────────────────────
                  Expanded(
                    child: Obx(() {
                      final step = controller.currentStep.value;
                      return AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, anim) => FadeTransition(
                          opacity: anim,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.05, 0),
                              end: Offset.zero,
                            ).animate(anim),
                            child: child,
                          ),
                        ),
                        child: KeyedSubtree(
                          key: ValueKey(step),
                          child: _buildStep(step, context),
                        ),
                      );
                    }),
                  ),

                  // ── Bottom navigation buttons ─────────────────────────
                  _BottomButtons(ctrl: controller),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(int step, BuildContext context) {
    switch (step) {
      case 1:
        return _Step1(ctrl: controller, context: context);
      case 2:
        return _Step2(ctrl: controller);
      case 3:
        return _Step3(ctrl: controller);
      case 4:
        return _Step4(ctrl: controller);
      case 5:
        return _Step5(ctrl: controller);
      case 6:
        return _Step6(ctrl: controller);
      case 7:
        return _Step7(ctrl: controller);
      case 8:
        return _Step8(ctrl: controller);
      default:
        return const SizedBox.shrink();
    }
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
// STEP 1 — Operative & Location Details
// ─────────────────────────────────────────────────────────────────────────────
class _Step1 extends StatelessWidget {
  final ReportIncidentController ctrl;
  final BuildContext context;
  const _Step1({required this.ctrl, required this.context});

  @override
  Widget build(BuildContext ctx) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Operative & Location Details'),
          const SizedBox(height: 20),
          _label('Operatives Name'),
          const SizedBox(height: 8),
          _textField(ctrl.operativesNameCtrl, maxLines: 1),
          const SizedBox(height: 18),
          _label('Date/Time of Incident'),
          const SizedBox(height: 8),
          Obx(
            () => GestureDetector(
              onTap: () => ctrl.pickDateTime(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 15,
                ),
                decoration: _fieldDecoration(),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        ctrl.formattedDateTime.isEmpty
                            ? 'DD-MM-YYYY 00:00'
                            : ctrl.formattedDateTime,
                        style: TextStyle(
                          fontSize: 14,
                          color: ctrl.formattedDateTime.isEmpty
                              ? const Color(0xFFAAAAAA)
                              : headingBlack,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.calendar_month_outlined,
                      color: subHeadingBlack,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          _label('Type of Incident'),
          const SizedBox(height: 8),
          Obx(
            () => Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: _fieldDecoration(),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  hint: const Text(
                    'Select',
                    style: TextStyle(fontSize: 14, color: Color(0xFFAAAAAA)),
                  ),
                  value: ctrl.selectedIncidentType.value,
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: subHeadingBlack,
                  ),
                  items: ctrl.incidentTypes
                      .map(
                        (t) => DropdownMenuItem(
                          value: t,
                          child: Text(t, style: const TextStyle(fontSize: 14)),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => ctrl.selectedIncidentType.value = v,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          _label('Location of Incident'),
          const SizedBox(height: 8),
          _textField(ctrl.locationCtrl, maxLines: 2),
          const SizedBox(height: 18),
          _label('Reported by'),
          const SizedBox(height: 8),
          _textField(ctrl.reportedByCtrl, maxLines: 2),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 2 — Description
// ─────────────────────────────────────────────────────────────────────────────
class _Step2 extends StatelessWidget {
  final ReportIncidentController ctrl;
  const _Step2({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _sectionTitle(
            'Description: Please explain fully and clearly what happened',
          ),
          const SizedBox(height: 20),
          _label('What happened (please give details)?'),
          const SizedBox(height: 8),
          _textField(ctrl.whatHappenedCtrl, maxLines: 7),
          const SizedBox(height: 200),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 3 — Details of All Parties Involved
// ─────────────────────────────────────────────────────────────────────────────
class _Step3 extends StatelessWidget {
  final ReportIncidentController ctrl;
  const _Step3({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Details of all Parties Involved'),
          const SizedBox(height: 20),
          _label('Details of all parties involved?'),
          const SizedBox(height: 8),
          _textField(ctrl.partiesInvolvedCtrl, maxLines: 6),
          const SizedBox(height: 200),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 4 — Details of Any Injuries
// ─────────────────────────────────────────────────────────────────────────────
class _Step4 extends StatelessWidget {
  final ReportIncidentController ctrl;
  const _Step4({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Details of Any Injuries'),
          const SizedBox(height: 20),
          _label('Details of all parties involved?'),
          const SizedBox(height: 10),
          Obx(
            () => _YesNoRow(
              selected: ctrl.injuriesOccurred.value,
              onTap: (v) => ctrl.injuriesOccurred.value = v,
            ),
          ),
          const SizedBox(height: 20),
          _label('Name of Injured Party'),
          const SizedBox(height: 8),
          _textField(ctrl.injuredNameCtrl, maxLines: 1),
          const SizedBox(height: 18),
          _label('Injuries (please give details)?'),
          const SizedBox(height: 8),
          _textField(ctrl.injuriesDetailCtrl, maxLines: 5),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 5 — Reporting of Incident
// ─────────────────────────────────────────────────────────────────────────────
class _Step5 extends StatelessWidget {
  final ReportIncidentController ctrl;
  const _Step5({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Reporting of Incident'),
          const SizedBox(height: 20),
          _label('Did you report it to your manager?'),
          const SizedBox(height: 10),
          Obx(
            () => _YesNoRow(
              selected: ctrl.reportedToManager.value,
              onTap: (v) => ctrl.reportedToManager.value = v,
            ),
          ),
          const SizedBox(height: 20),
          _label('Did you advise any company concerned?'),
          const SizedBox(height: 10),
          Obx(
            () => _YesNoRow(
              selected: ctrl.advisedCompany.value,
              onTap: (v) => ctrl.advisedCompany.value = v,
            ),
          ),
          const SizedBox(height: 20),
          _label('Was the company notified at a later date?'),
          const SizedBox(height: 10),
          Obx(
            () => _YesNoRow(
              selected: ctrl.notifiedLater.value,
              onTap: (v) => ctrl.notifiedLater.value = v,
            ),
          ),
          const SizedBox(height: 20),
          _label(
            'If Yes, please advise details of company and name of individual to whom reported?',
          ),
          const SizedBox(height: 8),
          _textField(ctrl.reportingDetailsCtrl, maxLines: 4),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 6 — Witness Details (Primary)
// ─────────────────────────────────────────────────────────────────────────────
class _Step6 extends StatelessWidget {
  final ReportIncidentController ctrl;
  const _Step6({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Witness Details'),
          const SizedBox(height: 20),
          _label('Was there any witnesses?'),
          const SizedBox(height: 10),
          Obx(
            () => _YesNoRow(
              selected: ctrl.anyWitnesses.value,
              onTap: (v) => ctrl.anyWitnesses.value = v,
            ),
          ),
          const SizedBox(height: 20),
          _label('Witness Name'),
          const SizedBox(height: 8),
          _textField(ctrl.witnessNameCtrl, maxLines: 1),
          const SizedBox(height: 18),
          _label('Witness Address'),
          const SizedBox(height: 8),
          _textField(ctrl.witnessAddressCtrl, maxLines: 2),
          const SizedBox(height: 18),
          _label('Other Witnesses Details'),
          const SizedBox(height: 8),
          _textField(ctrl.otherWitnessDetailsCtrl, maxLines: 3),
          const SizedBox(height: 18),
          _label('Witness Contact Number'),
          const SizedBox(height: 8),
          _textField(
            ctrl.witnessContactCtrl,
            maxLines: 1,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 7 — Additional Witness Details
// ─────────────────────────────────────────────────────────────────────────────
class _Step7 extends StatelessWidget {
  final ReportIncidentController ctrl;
  const _Step7({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Additional Witness Details'),
          const SizedBox(height: 20),
          _label('Was there any other witnesses?'),
          const SizedBox(height: 10),
          Obx(
            () => _YesNoRow(
              selected: ctrl.anyWitnesses7.value,
              onTap: (v) => ctrl.anyWitnesses7.value = v,
            ),
          ),
          const SizedBox(height: 20),
          _label('Witness Name'),
          const SizedBox(height: 8),
          _textField(ctrl.witnessName7Ctrl, maxLines: 1),
          const SizedBox(height: 18),
          _label('Witness Address'),
          const SizedBox(height: 8),
          _textField(ctrl.witnessAddress7Ctrl, maxLines: 2),
          const SizedBox(height: 18),
          _label('Other Witnesses Details'),
          const SizedBox(height: 8),
          _textField(ctrl.otherWitnessDetails7Ctrl, maxLines: 3),
          const SizedBox(height: 18),
          _label('Witness Contact Number'),
          const SizedBox(height: 8),
          _textField(
            ctrl.witnessContact7Ctrl,
            maxLines: 1,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// STEP 8 — Supporting Images + Confirmation
// ─────────────────────────────────────────────────────────────────────────────
class _Step8 extends StatelessWidget {
  final ReportIncidentController ctrl;
  const _Step8({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Supporting Images'),
          const SizedBox(height: 20),

          // Dashed upload box
          GestureDetector(
            onTap: () {
              // TODO: image picker
            },
            child: Container(
              width: double.infinity,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: CustomPaint(
                painter: _DashedBorderPainter(),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.camera_alt_outlined,
                      color: primaryColor,
                      size: 38,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Drag & Drop your files or Browse',
                      style: TextStyle(
                        fontSize: 14,
                        color: primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Confirmation checkbox
          Obx(
            () => GestureDetector(
              onTap: () => ctrl.isConfirmed.value = !ctrl.isConfirmed.value,
              behavior: HitTestBehavior.opaque,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20,
                    width: 20,
                    child: Checkbox(
                      value: ctrl.isConfirmed.value,
                      onChanged: (v) => ctrl.isConfirmed.value = v!,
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
                      'I confirm that all of the information entered above is true to the best of my knowledge.',
                      style: TextStyle(
                        fontSize: 13,
                        color: headingBlack,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 200),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Bottom navigation buttons
// ─────────────────────────────────────────────────────────────────────────────
class _BottomButtons extends StatelessWidget {
  final ReportIncidentController ctrl;
  const _BottomButtons({required this.ctrl});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final step = ctrl.currentStep.value;
      final isFirst = step == 1;
      final isLast = step == 8;

      return Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Row(
          children: [
            if (!isFirst) ...[
              Expanded(
                child: SizedBox(
                  height: 54,
                  child: OutlinedButton(
                    onPressed: ctrl.goBack,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryColor,
                      side: const BorderSide(color: primaryColor, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Back',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: SizedBox(
                height: 54,
                child: ElevatedButton(
                  onPressed: isLast ? ctrl.onSubmit : ctrl.goNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    isLast ? 'Submit' : 'Next',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Yes / No toggle row
// ─────────────────────────────────────────────────────────────────────────────
class _YesNoRow extends StatelessWidget {
  final bool? selected; // true=Yes, false=No, null=none
  final ValueChanged<bool> onTap;

  const _YesNoRow({required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _YesNoButton(
          label: 'Yes',
          isSelected: selected == true,
          onTap: () => onTap(true),
        ),
        const SizedBox(width: 14),
        _YesNoButton(
          label: 'No',
          isSelected: selected == false,
          onTap: () => onTap(false),
        ),
      ],
    );
  }
}

class _YesNoButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _YesNoButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 50,
          decoration: BoxDecoration(
            color: isSelected ? primaryColor : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(12),
            border: isSelected
                ? null
                : Border.all(color: const Color(0xFFE2E8F0), width: 1),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : const Color(0xFF1E3A5F),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared helper widgets & helpers
// ─────────────────────────────────────────────────────────────────────────────

Widget _sectionTitle(String text) => Text(
  text,
  style: const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: headingBlack,
    height: 1.4,
  ),
);

Widget _label(String text) => Text(
  text,
  style: const TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: headingBlack,
  ),
);

Widget _textField(
  TextEditingController ctrl, {
  int maxLines = 1,
  TextInputType keyboardType = TextInputType.text,
}) => TextField(
  controller: ctrl,
  maxLines: maxLines,
  keyboardType: keyboardType,
  style: const TextStyle(fontSize: 14, color: headingBlack),
  decoration: InputDecoration(
    filled: true,
    fillColor: const Color(0xFFF7F8FA),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFE8E6EA), width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFE8E6EA), width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: primaryColor, width: 1.5),
    ),
  ),
);

BoxDecoration _fieldDecoration() => BoxDecoration(
  color: const Color(0xFFF7F8FA),
  borderRadius: BorderRadius.circular(12),
  border: Border.all(color: const Color(0xFFE8E6EA), width: 1),
);

// ─────────────────────────────────────────────────────────────────────────────
// Dashed border painter for step 8 upload box
// ─────────────────────────────────────────────────────────────────────────────
class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const dashWidth = 8.0;
    const dashSpace = 5.0;
    final paint = Paint()
      ..color = primaryColor
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          const Radius.circular(14),
        ),
      );

    final dashPath = Path();
    final pathMetrics = path.computeMetrics();
    for (final metric in pathMetrics) {
      double distance = 0;
      while (distance < metric.length) {
        final next = distance + dashWidth;
        dashPath.addPath(metric.extractPath(distance, next), Offset.zero);
        distance = next + dashSpace;
      }
    }
    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) => false;
}

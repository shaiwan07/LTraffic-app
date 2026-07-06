import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../common/colors.dart';
import '../controllers/add_timesheet_controller.dart';

class AddTimesheetScreen extends StatelessWidget {
  const AddTimesheetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AddTimesheetController());

    return Scaffold(
      backgroundColor: primaryColor,
      body: Column(
        children: [
          _buildHeader(ctrl),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: primary3Color,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildMetaInfo(ctrl),
                  const SizedBox(height: 10),
                  _buildStepIndicator(ctrl),
                  const Divider(height: 24, color: textFieldBorderColor),
                  Expanded(child: _buildDayForm(ctrl)),
                  _buildBottomButtons(ctrl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Blue header ───────────────────────────────────────────────────────────
  Widget _buildHeader(AddTimesheetController ctrl) {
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
                  onTap: ctrl.goPrev,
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
                    'Add Timesheet',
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

  // ── Week / Employee meta ──────────────────────────────────────────────────
  Widget _buildMetaInfo(AddTimesheetController ctrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Text(
            'Week Commencing: ${ctrl.weekCommencing}',
            style: const TextStyle(
              color: welcomeSubTex,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Employee Name: ${ctrl.employeeName} (${ctrl.employeeId})',
            style: const TextStyle(
              color: welcomeSubTex,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Timesheet Weekly',
            style: TextStyle(color: greyColor, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // ── Step indicator (7 pills) ──────────────────────────────────────────────
  Widget _buildStepIndicator(AddTimesheetController ctrl) {
    return Obx(
      () => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: List.generate(ctrl.days.length, (i) {
            final active = i <= ctrl.currentStep.value;
            return Expanded(
              child: GestureDetector(
                onTap: () => ctrl.goToStep(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  height: 6,
                  margin: EdgeInsets.only(
                    right: i < ctrl.days.length - 1 ? 6 : 0,
                  ),
                  decoration: BoxDecoration(
                    color: active ? primaryColor : const Color(0xFFDDE3EA),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // ── Day form ──────────────────────────────────────────────────────────────
  Widget _buildDayForm(AddTimesheetController ctrl) {
    return Obx(() {
      final idx = ctrl.currentStep.value;
      final day = ctrl.days[idx];
      // read tick to rebuild on dropdown changes
      ctrl.tick;

      return SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Day title
            Text(
              '${day.day} - ${day.date}',
              style: const TextStyle(
                color: headingBlack,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),

            // Hours Worked
            _fieldLabel('Hours Worked'),
            const SizedBox(height: 8),
            _textField(
              controller: day.hoursCtrl,
              hint: 'e.g. 8',
              inputType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d{0,2}\.?\d{0,1}'),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Location
            _fieldLabel('Location'),
            const SizedBox(height: 8),
            _textField(controller: day.locationCtrl, hint: 'Enter location'),
            const SizedBox(height: 18),

            // Activity
            _fieldLabel('Activity'),
            const SizedBox(height: 8),
            _dropdownField(
              value: ctrl.getActivity(idx),
              items: ctrl.activityOptions,
              hint: 'Select',
              onChanged: (v) => ctrl.setActivity(idx, v),
            ),
            const SizedBox(height: 18),

            // Contract
            _fieldLabel('Contract'),
            const SizedBox(height: 8),
            _dropdownField(
              value: ctrl.getContract(idx),
              items: ctrl.contractOptions,
              hint: 'Select',
              onChanged: (v) => ctrl.setContract(idx, v),
            ),
            const SizedBox(height: 24),
          ],
        ),
      );
    });
  }

  Widget _fieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: headingBlack,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    TextInputType inputType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: textFieldBorderColor),
      ),
      child: TextField(
        controller: controller,
        keyboardType: inputType,
        inputFormatters: inputFormatters,
        style: const TextStyle(color: headingBlack, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: greyColor, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget _dropdownField({
    required String? value,
    required List<String> items,
    required String hint,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: textFieldBorderColor),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: greyColor,
            size: 22,
          ),
          hint: Text(
            hint,
            style: const TextStyle(color: greyColor, fontSize: 14),
          ),
          style: const TextStyle(color: headingBlack, fontSize: 14),
          dropdownColor: primary3Color,
          borderRadius: BorderRadius.circular(12),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // ── Bottom buttons ────────────────────────────────────────────────────────
  Widget _buildBottomButtons(AddTimesheetController ctrl) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      decoration: BoxDecoration(
        color: primary3Color,
        border: const Border(top: BorderSide(color: textFieldBorderColor)),
        boxShadow: [
          BoxShadow(
            color: black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Obx(() {
        final isLast = ctrl.currentStep.value == ctrl.days.length - 1;
        return Row(
          children: [
            // Next button (hidden on last step)
            if (!isLast) ...[
              Expanded(
                child: GestureDetector(
                  onTap: ctrl.goNext,
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: primary3Color,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: primaryColor, width: 1.5),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'Next',
                      style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
            ],

            // Submit button
            Expanded(
              child: GestureDetector(
                onTap: ctrl.onSubmit,
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.30),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Submit',
                    style: TextStyle(
                      color: primary3Color,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

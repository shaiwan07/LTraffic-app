import 'dart:io';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../common/colors.dart';
import '../controllers/add_civils_job_controller.dart';

class AddCivilsJobView extends GetView<AddCivilsJobController> {
  const AddCivilsJobView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AddCivilsJobController());

    return Scaffold(
      backgroundColor: primaryColor,
      body: Column(
        children: [
          _buildHeader(),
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
                  _buildSubTitle(),
                  const Divider(height: 1, color: textFieldBorderColor),
                  Expanded(child: _buildForm(context)),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildSubmitButton(context),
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
                    child: const Icon(Icons.chevron_left,
                        color: headingBlack, size: 26),
                  ),
                ),
                const Expanded(
                  child: Text(
                    'Add Civils Job',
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

  // ── Sub title ─────────────────────────────────────────────────────────────
  Widget _buildSubTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Text(
        'Add Job to Wildanet Project',
        style: const TextStyle(
          color: welcomeSubTex,
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // ── Scrollable form ───────────────────────────────────────────────────────
  Widget _buildForm(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        physics: const BouncingScrollPhysics(),
        children: [
          // Job Status
          _fieldLabel('Job Status'),
          const SizedBox(height: 8),
          Obx(() => _dropdownField(
            value: controller.selectedJobStatus.value,
            items: controller.jobStatusOptions,
            error: controller.jobStatusError.value,
            onChanged: controller.setJobStatus,
          )),
          const SizedBox(height: 16),

          // Assigned To
          _fieldLabel('Asssigned To'),
          const SizedBox(height: 8),
          Obx(() => _dropdownField(
            value: controller.selectedAssignedTo.value,
            items: controller.assignedToOptions,
            error: controller.assignedToError.value,
            onChanged: controller.setAssignedTo,
          )),
          const SizedBox(height: 16),

          // Client
          _fieldLabel('Client'),
          const SizedBox(height: 8),
          Obx(() => _dropdownField(
            value: controller.selectedClient.value,
            items: controller.clientOptions,
            error: controller.clientError.value,
            onChanged: controller.setClient,
          )),
          const SizedBox(height: 16),

          // Authority
          _fieldLabel('Authority'),
          const SizedBox(height: 8),
          Obx(() => _dropdownField(
            value: controller.selectedAuthority.value,
            items: controller.authorityOptions,
            error: controller.authorityError.value,
            onChanged: controller.setAuthority,
          )),
          const SizedBox(height: 16),

          // Community
          _fieldLabel('Community'),
          const SizedBox(height: 8),
          Obx(() => _dropdownField(
            value: controller.selectedCommunity.value,
            items: controller.communityOptions,
            error: controller.communityError.value,
            onChanged: controller.setCommunity,
          )),
          const SizedBox(height: 16),

          // Job Number
          _fieldLabel('Job Number'),
          const SizedBox(height: 8),
          _textFormField(
            controller: controller.jobNumberCtrl,
            hint: '',
            validator: (v) =>
            (v == null || v.trim().isEmpty) ? 'Job number is required' : null,
          ),
          const SizedBox(height: 16),

          // Location
          _fieldLabel('Location'),
          const SizedBox(height: 8),
          _textFormField(
            controller: controller.locationCtrl,
            hint: '',
            validator: (v) =>
            (v == null || v.trim().isEmpty) ? 'Location is required' : null,
          ),
          const SizedBox(height: 16),

          // Post Code
          _fieldLabel('Post Code'),
          const SizedBox(height: 8),
          _textFormField(
            controller: controller.postCodeCtrl,
            hint: '',
            validator: (v) =>
            (v == null || v.trim().isEmpty) ? 'Post code is required' : null,
          ),
          const SizedBox(height: 16),

          // Permit Status
          _fieldLabel('Permit Status'),
          const SizedBox(height: 8),
          Obx(() => _dropdownField(
            value: controller.selectedPermitStatus.value,
            items: controller.permitStatusOptions,
            error: controller.permitStatusError.value,
            onChanged: controller.setPermitStatus,
          )),
          const SizedBox(height: 16),

          // Start Date
          _fieldLabel('Start Date'),
          const SizedBox(height: 8),
          Obx(() => _dateField(
            controller: controller.startDateCtrl,
            hint: 'DD-MM-YYYY 00:00',
            error: controller.startDateError.value,
            onTap: () =>
                controller.pickDate(context, isStart: true),
          )),
          const SizedBox(height: 16),

          // End Date
          _fieldLabel('End Date'),
          const SizedBox(height: 8),
          Obx(() => _dateField(
            controller: controller.endDateCtrl,
            hint: 'DD-MM-YYYY 00:00',
            error: controller.endDateError.value,
            onTap: () =>
                controller.pickDate(context, isStart: false),
          )),
          const SizedBox(height: 16),

          // Notes
          _fieldLabel('Notes'),
          const SizedBox(height: 8),
          _textFormField(
            controller: controller.notesCtrl,
            hint: '',
            maxLines: 4,
            validator: null, // optional
          ),
          const SizedBox(height: 20),

          // Upload Site Job Pack
          _fieldLabel('Upload Site Job Pack'),
          const SizedBox(height: 10),
          _buildUploadArea(context),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  // ── Field label ───────────────────────────────────────────────────────────
  Widget _fieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: headingBlack,
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  // ── Text form field ───────────────────────────────────────────────────────
  Widget _textFormField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: headingBlack, fontSize: 14),
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: greyColor, fontSize: 14),
        filled: true,
        fillColor: cardColor,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: textFieldBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: textFieldBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: primaryColor, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: statusRed),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: statusRed, width: 1.4),
        ),
        errorStyle: const TextStyle(color: statusRed, fontSize: 11.5),
      ),
    );
  }

  // ── Dropdown field ────────────────────────────────────────────────────────
  Widget _dropdownField({
    required String? value,
    required List<String> items,
    required String? error,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: error != null ? statusRed : textFieldBorderColor,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded,
                  color: greyColor, size: 22),
              hint: const Text(
                'Select',
                style: TextStyle(color: greyColor, fontSize: 14),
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
        ),
        if (error != null) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              error,
              style: const TextStyle(color: statusRed, fontSize: 11.5),
            ),
          ),
        ],
      ],
    );
  }

  // ── Date field ────────────────────────────────────────────────────────────
  Widget _dateField({
    required TextEditingController controller,
    required String hint,
    required String? error,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: AbsorbPointer(
            child: TextFormField(
              controller: controller,
              readOnly: true,
              style: const TextStyle(color: headingBlack, fontSize: 14),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: greyColor, fontSize: 14),
                filled: true,
                fillColor: cardColor,
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 13),
                suffixIcon: const Icon(Icons.calendar_today_outlined,
                    color: greyColor, size: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color:
                    error != null ? statusRed : textFieldBorderColor,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color:
                    error != null ? statusRed : textFieldBorderColor,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: primaryColor, width: 1.4),
                ),
              ),
            ),
          ),
        ),
        if (error != null) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              error,
              style: const TextStyle(color: statusRed, fontSize: 11.5),
            ),
          ),
        ],
      ],
    );
  }

  // ── Upload area ───────────────────────────────────────────────────────────
  Widget _buildUploadArea(BuildContext context) {
    return Obx(() {
      final file = controller.uploadedFile.value;
      final fileName = controller.uploadedFileName.value;

      return GestureDetector(
        onTap: controller.pickFile,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
          decoration: BoxDecoration(
            color: primary3Color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: primaryColor.withOpacity(0.5),
              width: 1.5,
              // dashed effect via custom painter below
            ),
          ),
          child: file != null
              ? _uploadedFilePreview(file, fileName ?? '')
              : _uploadPlaceholder(),
        ),
      );
    });
  }

  Widget _uploadPlaceholder() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.camera_alt_outlined,
          color: primaryColor,
          size: 36,
        ),
        const SizedBox(height: 10),
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(fontSize: 13.5, color: subHeadingBlack),
            children: [
              TextSpan(text: 'Drag & Drop your files or '),
              TextSpan(
                text: 'Browse',
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _uploadedFilePreview(File file, String fileName) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(
            file,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 56,
              height: 56,
              color: cardColor,
              child: const Icon(Icons.insert_drive_file,
                  color: primaryColor, size: 28),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            fileName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: headingBlack,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        GestureDetector(
          onTap: controller.removeFile,
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: statusRedBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.close, color: statusRed, size: 16),
          ),
        ),
      ],
    );
  }

  // ── Submit button ─────────────────────────────────────────────────────────
  Widget _buildSubmitButton(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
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
      child: Obx(() => GestureDetector(
        onTap: controller.isSubmitting.value
            ? null
            : () => controller.onSubmit(),
        child: Container(
          height: 52,
          width: double.infinity,
          decoration: BoxDecoration(
            color: controller.isSubmitting.value
                ? primaryColor.withOpacity(0.65)
                : primaryColor,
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
          child: controller.isSubmitting.value
              ? const SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              color: primary3Color,
              strokeWidth: 2.5,
            ),
          )
              : const Text(
            'Submit',
            style: TextStyle(
              color: primary3Color,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
        ),
      )),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../data/apis/api_methods/api_methods.dart';

class ReportIncidentController extends GetxController
    with GetTickerProviderStateMixin {
  // ── Step management ────────────────────────────────────────────────────────
  static const int totalSteps = 8;
  final currentStep = 1.obs;

  late AnimationController progressAnimController;
  late Animation<double> progressAnimation;
  final animatedProgress = 0.0.obs;

  // ── Step 1: Operative & Location Details ──────────────────────────────────
  final operativesNameCtrl = TextEditingController();
  final locationCtrl = TextEditingController();
  final reportedByCtrl = TextEditingController();

  final selectedDateTime = Rxn<DateTime>();
  final selectedIncidentType = RxnString();

  final incidentTypes = [
    'Accident',
    'Incident',
    'Near Miss',
    'Environmental',
    'Other',
  ];

  String get formattedDateTime {
    final dt = selectedDateTime.value;
    if (dt == null) return '';
    return '${_twoDigit(dt.day)}-${_twoDigit(dt.month)}-${dt.year} '
        '${_twoDigit(dt.hour)}:${_twoDigit(dt.minute)}';
  }

  String _twoDigit(int n) => n.toString().padLeft(2, '0');

  // ── Step 2: Description ────────────────────────────────────────────────────
  final whatHappenedCtrl = TextEditingController();

  // ── Step 3: Details of Parties Involved ───────────────────────────────────
  final partiesInvolvedCtrl = TextEditingController();

  // ── Step 4: Injury Details ─────────────────────────────────────────────────
  final injuriesOccurred = RxnBool(); // true=Yes, false=No, null=unselected
  final injuredNameCtrl = TextEditingController();
  final injuriesDetailCtrl = TextEditingController();

  // ── Step 5: Reporting of Incident ─────────────────────────────────────────
  final reportedToManager = RxnBool();
  final advisedCompany = RxnBool();
  final notifiedLater = RxnBool();
  final reportingDetailsCtrl = TextEditingController();

  // ── Step 6: Witness Details ────────────────────────────────────────────────
  final anyWitnesses = RxnBool();
  final witnessNameCtrl = TextEditingController();
  final witnessAddressCtrl = TextEditingController();
  final otherWitnessDetailsCtrl = TextEditingController();
  final witnessContactCtrl = TextEditingController();

  // ── Step 7: Additional Witness / Extra Details ─────────────────────────────
  // (mirrors step 6 layout for a second witness / overflow)
  final anyWitnesses7 = RxnBool();
  final witnessName7Ctrl = TextEditingController();
  final witnessAddress7Ctrl = TextEditingController();
  final otherWitnessDetails7Ctrl = TextEditingController();
  final witnessContact7Ctrl = TextEditingController();

  // ── Step 8: Supporting Images + Confirmation ──────────────────────────────
  final pickedImages = <String>[].obs; // file paths
  final isConfirmed = false.obs;

  // ── Form Keys ──────────────────────────────────────────────────────────────
  final step1Key = GlobalKey<FormState>();
  final step2Key = GlobalKey<FormState>();

  // ──────────────────────────────────────────────────────────────────────────

  @override
  void onInit() {
    super.onInit();
    progressAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _setProgress(1);
  }

  @override
  void onClose() {
    progressAnimController.dispose();
    operativesNameCtrl.dispose();
    locationCtrl.dispose();
    reportedByCtrl.dispose();
    whatHappenedCtrl.dispose();
    partiesInvolvedCtrl.dispose();
    injuredNameCtrl.dispose();
    injuriesDetailCtrl.dispose();
    reportingDetailsCtrl.dispose();
    witnessNameCtrl.dispose();
    witnessAddressCtrl.dispose();
    otherWitnessDetailsCtrl.dispose();
    witnessContactCtrl.dispose();
    witnessName7Ctrl.dispose();
    witnessAddress7Ctrl.dispose();
    otherWitnessDetails7Ctrl.dispose();
    witnessContact7Ctrl.dispose();
    super.onClose();
  }

  void _setProgress(int step) {
    final targetValue = step / totalSteps;
    progressAnimation = Tween<double>(
      begin: animatedProgress.value,
      end: targetValue,
    ).animate(CurvedAnimation(
      parent: progressAnimController,
      curve: Curves.easeInOut,
    ))
      ..addListener(() {
        animatedProgress.value = progressAnimation.value;
      });
    progressAnimController.forward(from: 0);
  }

  void goNext() {
    if (currentStep.value < totalSteps) {
      currentStep.value++;
      _setProgress(currentStep.value);
    }
  }

  void goBack() {
    if (currentStep.value > 1) {
      currentStep.value--;
      _setProgress(currentStep.value);
    } else {
      Get.back();
    }
  }

  void pickDateTime(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF1468AB)),
        ),
        child: child!,
      ),
    );
    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF1468AB)),
        ),
        child: child!,
      ),
    );
    if (time == null) return;

    selectedDateTime.value = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      pickedImages.value = [pickedFile.path];
    }
  }

  Future<void> onSubmit() async {
    // Basic validation
    if (selectedIncidentType.value == null ||
        operativesNameCtrl.text.trim().isEmpty ||
        locationCtrl.text.trim().isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please fill in the required fields (Incident Type, Operatives Name, Location).',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFFEBEB),
        colorText: const Color(0xFFE53E3E),
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (!isConfirmed.value) {
      Get.snackbar(
        'Confirmation Required',
        'Please confirm the information is true before submitting.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFFEBEB),
        colorText: const Color(0xFFE53E3E),
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    // Show loading
    Get.dialog(
      const Center(child: CircularProgressIndicator(color: Color(0xFF1468AB))),
      barrierDismissible: false,
    );

    final response = await ApiMethods.reportIncident(
      type: selectedIncidentType.value ?? 'Incident',
      report: whatHappenedCtrl.text.trim(),
      location: locationCtrl.text.trim(),
      involved: partiesInvolvedCtrl.text.trim(),
      anyoneinjured: injuriesOccurred.value == true ? 'Yes' : 'No',
      whowasinjured: injuredNameCtrl.text.trim(),
      injuryreport: injuriesDetailCtrl.text.trim(),
      reportit: reportedToManager.value == true ? 'Yes' : 'No',
      advise: advisedCompany.value == true ? 'Yes' : 'No',
      laterdate: notifiedLater.value == true ? 'Yes' : 'No',
      companydetails: reportingDetailsCtrl.text.trim(),
      witness: anyWitnesses.value == true ? 'Yes' : 'No',
      witnessname: witnessNameCtrl.text.trim(),
      witnessaddress: witnessAddressCtrl.text.trim(),
      witnesscontact: witnessContactCtrl.text.trim(),
      otherwitness: otherWitnessDetailsCtrl.text.trim(),
      confirmed: isConfirmed.value.toString(),
      imagePath: pickedImages.isNotEmpty ? pickedImages.first : null,
    );

    // Hide loading
    Get.back();

    if (response != null && response.success) {
      Get.snackbar(
        'Success',
        'Incident reported successfully.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFE8F5E9),
        colorText: const Color(0xFF2E7D32),
        margin: const EdgeInsets.all(16),
      );
      await Future.delayed(const Duration(seconds: 1));
      Get.back(); // Go back to previous screen
    } else {
      Get.snackbar(
        'Error',
        response?.message ?? 'Failed to report incident. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFFEBEB),
        colorText: const Color(0xFFE53E3E),
        margin: const EdgeInsets.all(16),
      );
    }
  }
}
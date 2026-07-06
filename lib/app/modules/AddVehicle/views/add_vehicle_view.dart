import 'package:flutter/material.dart';

import '../../../common/colors.dart';
import '../controllers/add_vehicle_controller.dart';


class AddVehicleScreen extends StatefulWidget {

  const AddVehicleScreen({super.key});

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen>
    with TickerProviderStateMixin {
  final _controller = AddVehicleController();
  final _pageController = PageController();
  int _currentStep = 0;
  final int _totalSteps = 7;

  // Animation controllers
  late AnimationController _progressAnimController;
  late Animation<double> _progressAnimation;
  late AnimationController _pageAnimController;
  late Animation<double> _pageFadeAnim;
  late Animation<Offset> _pageSlideAnim;

  final List<GlobalKey<FormState>> _formKeys =
  List.generate(7, (_) => GlobalKey<FormState>());

  @override
  void initState() {
    super.initState();
    _progressAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _progressAnimation = Tween<double>(begin: 0, end: 1 / _totalSteps).animate(
      CurvedAnimation(
          parent: _progressAnimController, curve: Curves.easeInOut),
    );
    _progressAnimController.forward();

    _pageAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _pageFadeAnim =
        Tween<double>(begin: 0, end: 1).animate(_pageAnimController);
    _pageSlideAnim = Tween<Offset>(
      begin: const Offset(0.08, 0),
      end: Offset.zero,
    ).animate(
        CurvedAnimation(parent: _pageAnimController, curve: Curves.easeOut));
    _pageAnimController.forward();
  }

  @override
  void dispose() {
    _progressAnimController.dispose();
    _pageAnimController.dispose();
    _pageController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _animateToStep(int step) {
    final double end = (step + 1) / _totalSteps;
    _progressAnimation = Tween<double>(
      begin: _progressAnimation.value,
      end: end,
    ).animate(
      CurvedAnimation(
          parent: _progressAnimController, curve: Curves.easeInOut),
    );
    _progressAnimController
      ..reset()
      ..forward();

    _pageAnimController.reset();
    _pageAnimController.forward();
  }

  void _goNext() {
    if (_currentStep < _totalSteps - 1) {
      setState(() {
        _currentStep++;
        _animateToStep(_currentStep);
      });
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _handleSubmit();
    }
  }

  void _goBack() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
        _animateToStep(_currentStep);
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pop(context);
    }
  }

  void _handleSubmit() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Vehicle inspection submitted successfully!'),
        backgroundColor: liteGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // ── Step titles ─────────────────────────────────────────────────────────
  static const List<String> _stepTitles = [
    'Driver & Vehicle Details',
    'Planning Your Trip',
    'Circle Check',
    'Under the Hood',
    'Behind the Wheel',
    'Vehicle Load, Weight & Trailer Checks',
    'Vehicle Condition Confirmation',
  ];

  @override
  Widget build(BuildContext context) {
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
                  _buildStepHeader(),
                  const Divider(height: 1, color: textFieldBorderColor),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        _buildStep1(),
                        _buildStep2(),
                        _buildStep3(),
                        _buildStep4(),
                        _buildStep5(),
                        _buildStep6(),
                        _buildStep7(),

                      ],
                    ),
                  ),
                  _buildNextButton(),
                  SizedBox(height: 40,)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────────────────────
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
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: _goBack,
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: const BoxDecoration(
                      color: primary3Color,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.chevron_left,
                        color: headingBlack, size: 24),
                  ),
                ),
                const Expanded(
                  child: Text(
                    'Add Vehicle',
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

  // ── Step header with animated progress ───────────────────────────────────
  Widget _buildStepHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
      child: Column(
        children: [
          Text(
            'Vehicle Daily Pre-trip Inspection and\nMileage Log',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: welcomeSubTex,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '${_currentStep + 1}/$_totalSteps Steps',
            style: const TextStyle(color: greyColor, fontSize: 13),
          ),
          const SizedBox(height: 10),
          AnimatedBuilder(
            animation: _progressAnimation,
            builder: (_, __) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: _progressAnimation.value,
                  minHeight: 6,
                  backgroundColor: textFieldBorderColor,
                  valueColor:
                  const AlwaysStoppedAnimation<Color>(primaryColor),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ── Next / Submit button ──────────────────────────────────────────────────
  Widget _buildNextButton() {
    final isLast = _currentStep == _totalSteps - 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: _goNext,
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)),
            elevation: 0,
          ),
          child: Text(
            isLast ? 'Submit' : 'Next',
            style: const TextStyle(
              color: primary3Color,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
            ),
          ),
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════════
  // REUSABLE WIDGETS
  // ════════════════════════════════════════════════════════════════════════

  Widget _stepContainer({required Widget child}) {
    return FadeTransition(
      opacity: _pageFadeAnim,
      child: SlideTransition(
        position: _pageSlideAnim,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 8),
          child: child,
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Text(
      title,
      style: const TextStyle(
        color: headingBlack,
        fontSize: 16,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  Widget _fieldLabel(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      label,
      style: const TextStyle(
        color: headingBlack,
        fontSize: 13.5,
        fontWeight: FontWeight.w500,
      ),
    ),
  );

  Widget _textInput(TextEditingController ctrl,
      {String? hint, int maxLines = 1}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl,
        maxLines: maxLines,
        style: const TextStyle(color: headingBlack, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: greyColor, fontSize: 13),
          filled: true,
          fillColor: cardColor,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
            const BorderSide(color: textFieldBorderColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
            const BorderSide(color: textFieldBorderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: primaryColor, width: 1.5),
          ),
        ),
      ),
    );
  }

  Widget _yesNoRow({
    required String label,
    required bool? value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fieldLabel(label),
          Row(
            children: [
              Expanded(
                child: _toggleBtn(
                  label: 'Yes',
                  selected: value == true,
                  onTap: () => setState(() => onChanged(true)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _toggleBtn(
                  label: 'No',
                  selected: value == false,
                  isNo: true,
                  onTap: () => setState(() => onChanged(false)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _toggleBtn({
    required String label,
    required bool selected,
    required VoidCallback onTap,
    bool isNo = false,
  }) {
    final selColor = isNo ? overdueRed : liteGreen;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 46,
        decoration: BoxDecoration(
          color: selected ? selColor.withOpacity(0.1) : cardColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? selColor : textFieldBorderColor,
            width: selected ? 1.8 : 1.2,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: selected ? selColor : subHeadingBlack,
            fontWeight:
            selected ? FontWeight.w700 : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════════
  // STEP PAGES
  // ════════════════════════════════════════════════════════════════════════

  // ── STEP 1 ───────────────────────────────────────────────────────────────
  Widget _buildStep1() {
    return _stepContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(_stepTitles[0]),
          _fieldLabel('Drivers Name'),
          _textInput(_controller.driverNameCtrl, hint: 'Enter driver name'),
          _fieldLabel('Vehicle Registration'),
          _textInput(_controller.vehicleRegCtrl,
              hint: 'Enter registration number'),
          _fieldLabel('Mileage'),
          _textInput(_controller.mileageCtrl, hint: 'Enter current mileage'),
          _fieldLabel('Inspection Date'),
          GestureDetector(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _controller.inspectionDate ?? DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2030),
                builder: (ctx, child) => Theme(
                  data: Theme.of(ctx).copyWith(
                    colorScheme: const ColorScheme.light(
                      primary: primaryColor,
                      onPrimary: primary3Color,
                    ),
                  ),
                  child: child!,
                ),
              );
              if (picked != null) {
                setState(() => _controller.inspectionDate = picked);
              }
            },
            child: Container(
              height: 50,
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: textFieldBorderColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _controller.inspectionDate == null
                        ? 'DD-MM-YYYY 00:00'
                        : '${_controller.inspectionDate!.day.toString().padLeft(2, '0')}-'
                        '${_controller.inspectionDate!.month.toString().padLeft(2, '0')}-'
                        '${_controller.inspectionDate!.year}',
                    style: TextStyle(
                      color: _controller.inspectionDate == null
                          ? greyColor
                          : headingBlack,
                      fontSize: 14,
                    ),
                  ),
                  const Icon(Icons.calendar_month_outlined,
                      color: greyColor, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── STEP 2 ───────────────────────────────────────────────────────────────
  Widget _buildStep2() {
    return _stepContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(_stepTitles[1]),
          _yesNoRow(
            label: 'Route planned?',
            value: _controller.routePlanned,
            onChanged: (v) => _controller.routePlanned = v,
          ),
          _yesNoRow(
            label: 'Road conditions check?',
            value: _controller.roadConditions,
            onChanged: (v) => _controller.roadConditions = v,
          ),
          _yesNoRow(
            label: 'Dressed for weather?',
            value: _controller.dressedForWeather,
            onChanged: (v) => _controller.dressedForWeather = v,
          ),
          _yesNoRow(
            label: 'Emergency equipment available?',
            value: _controller.emergencyEquipment,
            onChanged: (v) => _controller.emergencyEquipment = v,
          ),
        ],
      ),
    );
  }

  // ── STEP 3 ───────────────────────────────────────────────────────────────
  Widget _buildStep3() {
    return _stepContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(_stepTitles[2]),
          _yesNoRow(
            label: 'Tyre(s) condition good?',
            value: _controller.tyreCondition,
            onChanged: (v) => _controller.tyreCondition = v,
          ),
          _yesNoRow(
            label: 'Lights and signals?',
            value: _controller.lightsSignals,
            onChanged: (v) => _controller.lightsSignals = v,
          ),
          _yesNoRow(
            label: 'Windshield/Windows?',
            value: _controller.windshield,
            onChanged: (v) => _controller.windshield = v,
          ),
          _yesNoRow(
            label: 'Load secured?',
            value: _controller.loadSecured,
            onChanged: (v) => _controller.loadSecured = v,
          ),
        ],
      ),
    );
  }

  // ── STEP 4 ───────────────────────────────────────────────────────────────
  Widget _buildStep4() {
    return _stepContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(_stepTitles[3]),
          _yesNoRow(
            label: 'Washer fluid?',
            value: _controller.washerFluid,
            onChanged: (v) => _controller.washerFluid = v,
          ),
          _yesNoRow(
            label: 'Oil level?',
            value: _controller.oilLevel,
            onChanged: (v) => _controller.oilLevel = v,
          ),
          _yesNoRow(
            label: 'Fluids?',
            value: _controller.fluids,
            onChanged: (v) => _controller.fluids = v,
          ),
          _yesNoRow(
            label: 'Belts?',
            value: _controller.belts,
            onChanged: (v) => _controller.belts = v,
          ),
        ],
      ),
    );
  }

  // ── STEP 5 ───────────────────────────────────────────────────────────────
  Widget _buildStep5() {
    return _stepContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(_stepTitles[4]),
          _yesNoRow(
            label: 'Seatbelts On!?',
            value: _controller.seatbelts,
            onChanged: (v) => _controller.seatbelts = v,
          ),
          _yesNoRow(
            label: 'Horn/wipers?',
            value: _controller.hornWipers,
            onChanged: (v) => _controller.hornWipers = v,
          ),
          _yesNoRow(
            label: 'Mirrors?',
            value: _controller.mirrors,
            onChanged: (v) => _controller.mirrors = v,
          ),
          _yesNoRow(
            label: 'Brakes?',
            value: _controller.brakes,
            onChanged: (v) => _controller.brakes = v,
          ),
        ],
      ),
    );
  }

  // ── STEP 6 ───────────────────────────────────────────────────────────────
  Widget _buildStep6() {
    return _stepContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(_stepTitles[5]),
          _yesNoRow(
            label: 'Trailer Coupling Secured?',
            value: _controller.trailerCoupling,
            onChanged: (v) => _controller.trailerCoupling = v,
          ),
          _yesNoRow(
            label: 'Safety Breakaway Cable Secured?',
            value: _controller.safetyBreakaway,
            onChanged: (v) => _controller.safetyBreakaway = v,
          ),
          _yesNoRow(
            label: 'Load Safe & Secured?',
            value: _controller.loadSafe,
            onChanged: (v) => _controller.loadSafe = v,
          ),
          _yesNoRow(
            label: 'Load within Weight Limit of Vehicle and/or Trailer?',
            value: _controller.loadWeight,
            onChanged: (v) => _controller.loadWeight = v,
          ),
        ],
      ),
    );
  }

  // ── STEP 7 ───────────────────────────────────────────────────────────────
  Widget _buildStep7() {
    const conditionOptions = [
      'Excellent',
      'Good',
      'Fair',
      'Poor',
      'Damaged',
    ];

    return _stepContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(_stepTitles[6]),

          // Vehicle Condition Dropdown
          _fieldLabel('Vehicle Condition?'),
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            height: 50,
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: textFieldBorderColor),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _controller.vehicleCondition,
                hint: const Text(
                  'Select condition',
                  style: TextStyle(color: greyColor, fontSize: 13.5),
                ),
                icon: const Icon(Icons.keyboard_arrow_down_rounded,
                    color: greyColor),
                isExpanded: true,
                style: const TextStyle(color: headingBlack, fontSize: 14),
                items: conditionOptions
                    .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ))
                    .toList(),
                onChanged: (v) =>
                    setState(() => _controller.vehicleCondition = v),
              ),
            ),
          ),

          // Vehicle Safe to Drive
          _fieldLabel('Vehicle Safe to Drive?'),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Expanded(
                  child: _safetyToggleBtn(
                    label: 'Safe',
                    selected: _controller.vehicleSafe == true,
                    isUnsafe: false,
                    onTap: () =>
                        setState(() => _controller.vehicleSafe = true),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _safetyToggleBtn(
                    label: 'Unsafe',
                    selected: _controller.vehicleSafe == false,
                    isUnsafe: true,
                    onTap: () =>
                        setState(() => _controller.vehicleSafe = false),
                  ),
                ),
              ],
            ),
          ),

          // Defects text area
          _fieldLabel('Any Defects / Damage (please give details)?'),
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            child: TextFormField(
              controller: _controller.defectsCtrl,
              maxLines: 5,
              minLines: 5,
              style: const TextStyle(color: headingBlack, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Describe any defects or damage...',
                hintStyle:
                const TextStyle(color: greyColor, fontSize: 13),
                filled: true,
                fillColor: cardColor,
                contentPadding: const EdgeInsets.all(14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                  const BorderSide(color: textFieldBorderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                  const BorderSide(color: textFieldBorderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide:
                  const BorderSide(color: primaryColor, width: 1.5),
                ),
              ),
            ),
          ),

          // Confirmation checkbox
          GestureDetector(
            onTap: () => setState(
                    () => _controller.confirmChecked = !_controller.confirmChecked),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _controller.confirmChecked
                    ? liteBlue
                    : cardColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _controller.confirmChecked
                      ? primaryColor
                      : textFieldBorderColor,
                  width: _controller.confirmChecked ? 1.5 : 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: _controller.confirmChecked
                          ? primaryColor
                          : primary3Color,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: _controller.confirmChecked
                            ? primaryColor
                            : greyColor,
                        width: 1.5,
                      ),
                    ),
                    child: _controller.confirmChecked
                        ? const Icon(Icons.check,
                        color: primary3Color, size: 15)
                        : null,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'I confirm that all of the information entered above is true to the best of my knowledge.',
                      style: TextStyle(
                        color: subHeadingBlack,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // Safe/Unsafe toggle (larger coloured pill)
  Widget _safetyToggleBtn({
    required String label,
    required bool selected,
    required bool isUnsafe,
    required VoidCallback onTap,
  }) {
    final selColor = isUnsafe ? overdueRed : liteGreen;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 48,
        decoration: BoxDecoration(
          color: selected ? selColor : cardColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? selColor : textFieldBorderColor,
            width: selected ? 1.5 : 1.2,
          ),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isUnsafe ? Icons.warning_amber_rounded : Icons.check_circle_outline,
              color: selected ? primary3Color : selColor,
              size: 18,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: selected ? primary3Color : selColor,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 
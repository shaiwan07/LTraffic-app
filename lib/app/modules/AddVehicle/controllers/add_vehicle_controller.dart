import 'package:flutter/material.dart';
class AddVehicleController {

  // ── Step 1 ──
  final driverNameCtrl = TextEditingController();
  final vehicleRegCtrl = TextEditingController();
  final mileageCtrl = TextEditingController();
  DateTime? inspectionDate;

  // ── Step 2 ──
  bool? routePlanned;
  bool? roadConditions;
  bool? dressedForWeather;
  bool? emergencyEquipment;

  // ── Step 3 ──
  bool? tyreCondition;
  bool? lightsSignals;
  bool? windshield;
  bool? loadSecured;

  // ── Step 4 ──
  bool? washerFluid;
  bool? oilLevel;
  bool? fluids;
  bool? belts;

  // ── Step 5 ──
  bool? seatbelts;
  bool? hornWipers;
  bool? mirrors;
  bool? brakes;

  // ── Step 6 ──
  bool? trailerCoupling;
  bool? safetyBreakaway;
  bool? loadSafe;
  bool? loadWeight;

  // ── Step 7 ──
  String? vehicleCondition;
  bool? vehicleSafe;
  final defectsCtrl = TextEditingController();
  bool confirmChecked = false;

  void dispose() {
    driverNameCtrl.dispose();
    vehicleRegCtrl.dispose();
    mileageCtrl.dispose();
    defectsCtrl.dispose();
  }
}
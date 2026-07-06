class VehiclesResponseModel {
  final bool success;
  final List<VehicleModel> data;

  VehiclesResponseModel({required this.success, required this.data});

  factory VehiclesResponseModel.fromJson(Map<String, dynamic> json) =>
      VehiclesResponseModel(
        success: json['success'] ?? false,
        data: (json['data'] as List<dynamic>?)
                ?.map((e) => VehicleModel.fromJson(e))
                .toList() ??
            [],
      );
}

class VehicleDetailResponseModel {
  final bool success;
  final VehicleModel? data;

  VehicleDetailResponseModel({required this.success, this.data});

  factory VehicleDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      VehicleDetailResponseModel(
        success: json['success'] ?? false,
        data: json['data'] != null ? VehicleModel.fromJson(json['data']) : null,
      );
}

class VehicleModel {
  final int id;
  final String drivername;
  final String vehiclereg;
  final int mileage;
  final String arrivalDatetime;
  final String routeplanned;
  final String roadconditions;
  final String dressedforweather;
  final String emergencyequip;
  final String tires;
  final String lights;
  final String windows;
  final String loads;
  final String washer;
  final String oil;
  final String fluid;
  final String belts;
  final String seatbelt;
  final String horn;
  final String mirrors;
  final String brakes;
  final String trailercoupling;
  final String safetyconnection;
  final String loadsecured;
  final String loadweight;
  final String vehiclecondition;
  final String safe;
  final String report;
  final String notes;

  VehicleModel({
    required this.id,
    required this.drivername,
    required this.vehiclereg,
    required this.mileage,
    required this.arrivalDatetime,
    required this.routeplanned,
    required this.roadconditions,
    required this.dressedforweather,
    required this.emergencyequip,
    required this.tires,
    required this.lights,
    required this.windows,
    required this.loads,
    required this.washer,
    required this.oil,
    required this.fluid,
    required this.belts,
    required this.seatbelt,
    required this.horn,
    required this.mirrors,
    required this.brakes,
    required this.trailercoupling,
    required this.safetyconnection,
    required this.loadsecured,
    required this.loadweight,
    required this.vehiclecondition,
    required this.safe,
    required this.report,
    required this.notes,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) => VehicleModel(
        id: json['id'] ?? 0,
        drivername: json['drivername'] ?? '',
        vehiclereg: json['vehiclereg'] ?? '',
        mileage: json['mileage'] ?? 0,
        arrivalDatetime: json['arrival_datetime'] ?? '',
        routeplanned: json['routeplanned'] ?? '',
        roadconditions: json['roadconditions'] ?? '',
        dressedforweather: json['dressedforweather'] ?? '',
        emergencyequip: json['emergencyequip'] ?? '',
        tires: json['tires'] ?? '',
        lights: json['lights'] ?? '',
        windows: json['windows'] ?? '',
        loads: json['loads'] ?? '',
        washer: json['washer'] ?? '',
        oil: json['oil'] ?? '',
        fluid: json['fluid'] ?? '',
        belts: json['belts'] ?? '',
        seatbelt: json['seatbelt'] ?? '',
        horn: json['horn'] ?? '',
        mirrors: json['mirrors'] ?? '',
        brakes: json['brakes'] ?? '',
        trailercoupling: json['trailercoupling'] ?? '',
        safetyconnection: json['safetyconnection'] ?? '',
        loadsecured: json['loadsecured'] ?? '',
        loadweight: json['loadweight'] ?? '',
        vehiclecondition: json['vehiclecondition'] ?? '',
        safe: json['safe'] ?? '',
        report: json['report'] ?? '',
        notes: json['notes'] ?? '',
      );
}

class IncidentsResponseModel {
  final bool success;
  final List<IncidentModel> data;

  IncidentsResponseModel({required this.success, required this.data});

  factory IncidentsResponseModel.fromJson(Map<String, dynamic> json) =>
      IncidentsResponseModel(
        success: json['success'] ?? false,
        data: (json['data'] as List<dynamic>?)
                ?.map((e) => IncidentModel.fromJson(e))
                .toList() ??
            [],
      );
}

class IncidentModel {
  final int id;
  final String operativesname;
  final String arrivalDatetime;
  final String type;
  final String location;
  final String reportedby;
  final String report;
  final String involved;
  final String anyoneinjured;
  final String whowasinjured;
  final String injuryreport;
  final String reportit;
  final String advise;
  final String laterdate;
  final String companydetails;
  final String witness;
  final String witnessname;
  final String witnessaddress;
  final String witnesscontact;
  final String otherwitness;
  final String notes;
  final String status;
  final String image;
  final String imageUrl;

  IncidentModel({
    required this.id,
    required this.operativesname,
    required this.arrivalDatetime,
    required this.type,
    required this.location,
    required this.reportedby,
    required this.report,
    required this.involved,
    required this.anyoneinjured,
    required this.whowasinjured,
    required this.injuryreport,
    required this.reportit,
    required this.advise,
    required this.laterdate,
    required this.companydetails,
    required this.witness,
    required this.witnessname,
    required this.witnessaddress,
    required this.witnesscontact,
    required this.otherwitness,
    required this.notes,
    required this.status,
    required this.image,
    required this.imageUrl,
  });

  factory IncidentModel.fromJson(Map<String, dynamic> json) => IncidentModel(
    id: json['id'] ?? 0,
    operativesname: json['operativesname'] ?? '',
    arrivalDatetime: json['arrival_datetime'] ?? '',
    type: json['type'] ?? '',
    location: json['location'] ?? '',
    reportedby: json['reportedby'] ?? '',
    report: json['report'] ?? '',
    involved: json['involved'] ?? '',
    anyoneinjured: json['anyoneinjured'] ?? '',
    whowasinjured: json['whowasinjured'] ?? '',
    injuryreport: json['injuryreport'] ?? '',
    reportit: json['reportit'] ?? '',
    advise: json['advise'] ?? '',
    laterdate: json['laterdate'] ?? '',
    companydetails: json['companydetails'] ?? '',
    witness: json['witness'] ?? '',
    witnessname: json['witnessname'] ?? '',
    witnessaddress: json['witnessaddress'] ?? '',
    witnesscontact: json['witnesscontact'] ?? '',
    otherwitness: json['otherwitness'] ?? '',
    notes: json['notes'] ?? '',
    status: json['status'] ?? '',
    image: json['image'] ?? '',
    imageUrl: json['image_url'] ?? '',
  );

  /// Comma-separated image_url string split into a list.
  List<String> get imageUrls =>
      imageUrl.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
}

class ReportIncidentResponseModel {
  final bool success;
  final String message;
  final int? dataId;

  ReportIncidentResponseModel({
    required this.success,
    required this.message,
    this.dataId,
  });

  factory ReportIncidentResponseModel.fromJson(Map<String, dynamic> json) =>
      ReportIncidentResponseModel(
        success: json['success'] ?? false,
        message: json['message'] ?? '',
        dataId: json['data'] != null ? json['data']['id'] : null,
      );
}

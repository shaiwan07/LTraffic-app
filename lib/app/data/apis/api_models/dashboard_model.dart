class DashboardResponseModel {
  final bool success;
  final DashboardData? data;

  DashboardResponseModel({required this.success, this.data});

  factory DashboardResponseModel.fromJson(Map<String, dynamic> json) =>
      DashboardResponseModel(
        success: json['success'] ?? false,
        data: json['data'] != null
            ? DashboardData.fromJson(json['data'])
            : null,
      );
}

class DashboardData {
  final DashboardStats stats;
  final List<IncidentSummary> incidentsSummary;
  final List<RecentTimesheet> recentTimesheets;

  DashboardData({
    required this.stats,
    required this.incidentsSummary,
    required this.recentTimesheets,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) => DashboardData(
    stats: DashboardStats.fromJson(json['stats'] ?? {}),
    incidentsSummary: (json['incidents_summary'] as List<dynamic>?)
            ?.map((e) => IncidentSummary.fromJson(e))
            .toList() ??
        [],
    recentTimesheets: (json['recent_timesheets'] as List<dynamic>?)
            ?.map((e) => RecentTimesheet.fromJson(e))
            .toList() ??
        [],
  );
}

class DashboardStats {
  final int pendingTimesheets;
  final int submittedTimesheets;
  final int unreadBulletins;
  final int vehicleChecks;

  DashboardStats({
    required this.pendingTimesheets,
    required this.submittedTimesheets,
    required this.unreadBulletins,
    required this.vehicleChecks,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) => DashboardStats(
    pendingTimesheets: json['pending_timesheets'] ?? 0,
    submittedTimesheets: json['submitted_timesheets'] ?? 0,
    unreadBulletins: json['unread_bulletins'] ?? 0,
    vehicleChecks: json['vehicle_checks'] ?? 0,
  );
}

class IncidentSummary {
  final String type;
  final int count;

  IncidentSummary({required this.type, required this.count});

  factory IncidentSummary.fromJson(Map<String, dynamic> json) =>
      IncidentSummary(
        type: json['type'] ?? '',
        count: json['count'] ?? 0,
      );
}

class RecentTimesheet {
  final int id;
  final String week;
  final String ltrafficid;
  final String name;
  final String comments;
  final String status;
  final List<TimesheetDay> days;

  RecentTimesheet({
    required this.id,
    required this.week,
    required this.ltrafficid,
    required this.name,
    required this.comments,
    required this.status,
    required this.days,
  });

  factory RecentTimesheet.fromJson(Map<String, dynamic> json) =>
      RecentTimesheet(
        id: json['id'] ?? 0,
        week: json['week'] ?? '',
        ltrafficid: json['ltrafficid'] ?? '',
        name: json['name'] ?? '',
        comments: json['comments'] ?? '',
        status: json['status'] ?? '',
        days: (json['days'] as List<dynamic>?)
                ?.map((e) => TimesheetDay.fromJson(e))
                .toList() ??
            [],
      );
}

class TimesheetDay {
  final String date;
  final String hours;
  final String location;
  final String activity;
  final String contract;

  TimesheetDay({
    required this.date,
    required this.hours,
    required this.location,
    required this.activity,
    required this.contract,
  });

  factory TimesheetDay.fromJson(Map<String, dynamic> json) => TimesheetDay(
    date: json['date'] ?? '',
    hours: json['hours'] ?? '',
    location: json['location'] ?? '',
    activity: json['activity'] ?? '',
    contract: json['contract'] ?? '',
  );
}

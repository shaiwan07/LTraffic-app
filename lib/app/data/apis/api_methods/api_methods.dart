import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api_constants/api_url_constants.dart';
import '../api_models/auth_model.dart';
import '../api_models/bulletin_model.dart';
import '../api_models/contact_model.dart';
import '../api_models/dashboard_model.dart';
import '../api_models/document_model.dart';
import '../api_models/incident_model.dart';
import '../api_models/vehicle_model.dart';
import '../dio_client/dio_client.dart';

class ApiMethods {
  static Dio get _dio => DioClient.instance.dio;

  // ──────────────────────────────────────────────────────────────────────────
  // AUTH
  // ──────────────────────────────────────────────────────────────────────────

  // ── Session key constants ───────────────────────────────────────────────────
  static const String _kToken    = 'auth_token';
  static const String _kUserId   = 'auth_user_id';
  static const String _kUserName = 'auth_user_name';
  static const String _kEmail    = 'auth_email';
  static const String _kTeam     = 'auth_team';
  static const String _kLevel    = 'auth_level';

  /// POST /api/auth/login — calls API, saves full session on success.
  static Future<LoginResponseModel?> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiUrlConstants.endPointLogin,
        data: {'email': email, 'password': password},
      );
      final model = LoginResponseModel.fromJson(response.data);
      if (model.success && model.data != null) {
        await saveSession(model.data!);
      }
      return model;
    } on DioException catch (e) {
      _handleError('login', e);
      return null;
    }
  }

  /// GET /api/auth/me
  static Future<AuthMeResponseModel?> getMe() async {
    try {
      final response = await _dio.get(ApiUrlConstants.endPointMe);
      return AuthMeResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getMe', e);
      return null;
    }
  }

  /// POST /api/auth/logout — calls API then wipes local session.
  static Future<void> logout() async {
    try {
      await _dio.post(ApiUrlConstants.endPointLogout);
    } on DioException catch (e) {
      _handleError('logout', e);
      // Even if the server call fails, clear the local session below.
    }
    await clearSession();
  }

  // ── Session helpers ─────────────────────────────────────────────────────────

  /// Persist all relevant user info after a successful login.
  static Future<void> saveSession(LoginData data) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kToken,    data.token);
    await sp.setInt   (_kUserId,   data.user.id);
    await sp.setString(_kUserName, data.user.name.isNotEmpty
        ? data.user.name
        : data.user.username);
    await sp.setString(_kEmail,    data.user.email);
    await sp.setString(_kTeam,     data.user.team);
    await sp.setInt   (_kLevel,    data.user.level);
  }

  /// Wipe all session keys from SharedPreferences.
  static Future<void> clearSession() async {
    final sp = await SharedPreferences.getInstance();
    await sp.remove(_kToken);
    await sp.remove(_kUserId);
    await sp.remove(_kUserName);
    await sp.remove(_kEmail);
    await sp.remove(_kTeam);
    await sp.remove(_kLevel);
  }

  /// Returns true if a valid token exists locally.
  static Future<bool> isLoggedIn() async {
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString(_kToken);
    return token != null && token.isNotEmpty;
  }

  // ── Cached user getters (no network) ───────────────────────────────────────

  static Future<String> getCachedUserName() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_kUserName) ?? '';
  }

  static Future<String> getCachedEmail() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_kEmail) ?? '';
  }

  static Future<String> getCachedTeam() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_kTeam) ?? '';
  }

  static Future<int> getCachedLevel() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getInt(_kLevel) ?? 0;
  }

  // ──────────────────────────────────────────────────────────────────────────
  // DASHBOARD
  // ──────────────────────────────────────────────────────────────────────────

  /// GET /api/dashboard
  static Future<DashboardResponseModel?> getDashboard() async {
    try {
      final response = await _dio.get(ApiUrlConstants.endPointDashboard);
      return DashboardResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getDashboard', e);
      return null;
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // BULLETINS
  // ──────────────────────────────────────────────────────────────────────────

  /// GET /api/bulletins?page=1&limit=20
  static Future<BulletinsResponseModel?> getBulletins({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get(
        ApiUrlConstants.endPointBulletins,
        queryParameters: {'page': page, 'limit': limit},
      );
      return BulletinsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getBulletins', e);
      return null;
    }
  }

  /// GET /api/bulletins/{id}
  static Future<BulletinDetailResponseModel?> getBulletinById(int id) async {
    try {
      final response = await _dio.get('${ApiUrlConstants.endPointBulletins}/$id');
      return BulletinDetailResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getBulletinById', e);
      return null;
    }
  }

  /// POST /api/bulletins/{id}/acknowledge
  static Future<AcknowledgeResponseModel?> acknowledgeBulletin(int id) async {
    try {
      final response = await _dio.post(
        '${ApiUrlConstants.endPointBulletins}/$id/acknowledge',
      );
      return AcknowledgeResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('acknowledgeBulletin', e);
      return null;
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // CONTACTS
  // ──────────────────────────────────────────────────────────────────────────

  /// GET /api/contacts?search=
  static Future<ContactsResponseModel?> getContacts({String search = ''}) async {
    try {
      final response = await _dio.get(
        ApiUrlConstants.endPointContacts,
        queryParameters: search.isNotEmpty ? {'search': search} : null,
      );
      return ContactsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getContacts', e);
      return null;
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // DOCUMENTS
  // ──────────────────────────────────────────────────────────────────────────

  /// GET /api/documents/method-statements?search=
  static Future<DocumentsResponseModel?> getMethodStatements({
    String search = '',
  }) async {
    try {
      final response = await _dio.get(
        ApiUrlConstants.endPointMethodStatements,
        queryParameters: search.isNotEmpty ? {'search': search} : null,
      );
      return DocumentsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getMethodStatements', e);
      return null;
    }
  }

  /// GET /api/documents/policies?search=
  static Future<DocumentsResponseModel?> getPolicies({
    String search = '',
  }) async {
    try {
      final response = await _dio.get(
        ApiUrlConstants.endPointPolicies,
        queryParameters: search.isNotEmpty ? {'search': search} : null,
      );
      return DocumentsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getPolicies', e);
      return null;
    }
  }

  /// GET /api/documents/coshh?search=
  static Future<DocumentsResponseModel?> getCoshh({String search = ''}) async {
    try {
      final response = await _dio.get(
        ApiUrlConstants.endPointCoshh,
        queryParameters: search.isNotEmpty ? {'search': search} : null,
      );
      return DocumentsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getCoshh', e);
      return null;
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // INCIDENTS
  // ──────────────────────────────────────────────────────────────────────────

  /// GET /api/incidents/mine
  static Future<IncidentsResponseModel?> getMyIncidents() async {
    try {
      final response = await _dio.get(ApiUrlConstants.endPointMyIncidents);
      return IncidentsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getMyIncidents', e);
      return null;
    }
  }

  /// GET /api/incidents?type=&status=&search=&page=&limit=
  static Future<IncidentsResponseModel?> getIncidents({
    String type = '',
    String status = '',
    String search = '',
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final Map<String, dynamic> query = {'page': page, 'limit': limit};
      if (type.isNotEmpty) query['type'] = type;
      if (status.isNotEmpty) query['status'] = status;
      if (search.isNotEmpty) query['search'] = search;

      final response = await _dio.get(
        ApiUrlConstants.endPointIncidents,
        queryParameters: query,
      );
      return IncidentsResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getIncidents', e);
      return null;
    }
  }

  /// POST /api/incidents (multipart/form-data)
  static Future<ReportIncidentResponseModel?> reportIncident({
    required String type,
    required String report,
    required String location,
    required String involved,
    required String anyoneinjured,
    required String whowasinjured,
    required String injuryreport,
    required String reportit,
    required String advise,
    required String laterdate,
    required String companydetails,
    required String witness,
    required String witnessname,
    required String witnessaddress,
    required String witnesscontact,
    required String otherwitness,
    required String confirmed,
    String? imagePath,
  }) async {
    try {
      final formData = FormData.fromMap({
        'type': type,
        'report': report,
        'location': location,
        'involved': involved,
        'anyoneinjured': anyoneinjured,
        'whowasinjured': whowasinjured,
        'injuryreport': injuryreport,
        'reportit': reportit,
        'advise': advise,
        'laterdate': laterdate,
        'companydetails': companydetails,
        'witness': witness,
        'witnessname': witnessname,
        'witnessaddress': witnessaddress,
        'witnesscontact': witnesscontact,
        'otherwitness': otherwitness,
        'confirmed': confirmed,
      });

      if (imagePath != null && imagePath.isNotEmpty) {
        formData.files.add(MapEntry(
          'image',
          await MultipartFile.fromFile(imagePath),
        ));
      }

      final response = await _dio.post(
        ApiUrlConstants.endPointIncidents,
        data: formData,
      );

      return ReportIncidentResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('reportIncident', e);
      return null;
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // VEHICLES
  // ──────────────────────────────────────────────────────────────────────────

  /// GET /api/vehicles/mine?page=1&limit=20
  static Future<VehiclesResponseModel?> getMyVehicles({
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get(
        ApiUrlConstants.endPointMyVehicles,
        queryParameters: {'page': page, 'limit': limit},
      );
      return VehiclesResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getMyVehicles', e);
      return null;
    }
  }

  /// GET /api/vehicles?search=&page=1&limit=20
  static Future<VehiclesResponseModel?> getVehicles({
    String search = '',
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final Map<String, dynamic> query = {'page': page, 'limit': limit};
      if (search.isNotEmpty) query['search'] = search;

      final response = await _dio.get(
        ApiUrlConstants.endPointVehicles,
        queryParameters: query,
      );
      return VehiclesResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getVehicles', e);
      return null;
    }
  }

  /// GET /api/vehicles/{id}
  static Future<VehicleDetailResponseModel?> getVehicleById(int id) async {
    try {
      final response = await _dio.get('${ApiUrlConstants.endPointVehicles}/$id');
      return VehicleDetailResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      _handleError('getVehicleById', e);
      return null;
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // HELPER
  // ──────────────────────────────────────────────────────────────────────────

  static void _handleError(String method, DioException e) {
    print('[ApiMethods.$method] DioException → '
        'type: ${e.type}, '
        'status: ${e.response?.statusCode}, '
        'message: ${e.message}');
  }
}

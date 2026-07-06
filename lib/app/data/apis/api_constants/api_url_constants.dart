class ApiUrlConstants {
  // ─── Base URLs ────────────────────────────────────────────────────────────
  static const String baseUrl = 'https://api.ltraffic.co.uk';

  // ─── Auth ─────────────────────────────────────────────────────────────────
  static const String endPointLogin = '/api/auth/login';
  static const String endPointMe = '/api/auth/me';
  static const String endPointLogout = '/api/auth/logout';

  // ─── Dashboard ────────────────────────────────────────────────────────────
  static const String endPointDashboard = '/api/dashboard';

  // ─── Bulletins ────────────────────────────────────────────────────────────
  static const String endPointBulletins = '/api/bulletins';
  // GET  /api/bulletins/{id}           → '$endPointBulletins/{id}'
  // POST /api/bulletins/{id}/acknowledge → '$endPointBulletins/{id}/acknowledge'

  // ─── Contacts ─────────────────────────────────────────────────────────────
  static const String endPointContacts = '/api/contacts';

  // ─── Documents ────────────────────────────────────────────────────────────
  static const String endPointMethodStatements = '/api/documents/method-statements';
  static const String endPointPolicies = '/api/documents/policies';
  static const String endPointCoshh = '/api/documents/coshh';

  // ─── Incidents ────────────────────────────────────────────────────────────
  static const String endPointIncidents = '/api/incidents';
  static const String endPointMyIncidents = '/api/incidents/mine';

  // ─── Vehicles ─────────────────────────────────────────────────────────────
  static const String endPointVehicles = '/api/vehicles';
  static const String endPointMyVehicles = '/api/vehicles/mine';
}

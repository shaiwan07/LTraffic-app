// ─── Login ────────────────────────────────────────────────────────────────────

class LoginRequestModel {
  final String email;
  final String password;

  LoginRequestModel({required this.email, required this.password});

  Map<String, dynamic> toJson() => {'email': email, 'password': password};
}

class LoginResponseModel {
  final bool success;
  final String message;
  final LoginData? data;

  LoginResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      LoginResponseModel(
        success: json['success'] ?? false,
        message: json['message'] ?? '',
        data: json['data'] != null ? LoginData.fromJson(json['data']) : null,
      );
}

class LoginData {
  final String token;
  final UserModel user;

  LoginData({required this.token, required this.user});

  factory LoginData.fromJson(Map<String, dynamic> json) => LoginData(
    token: json['token'] ?? '',
    user: UserModel.fromJson(json['user']),
  );
}

class UserModel {
  final int id;
  final String username;
  final String name;
  final String email;
  final int level;
  final String levelName;
  final String ltrafficid;
  final String team;
  final String vehiclereg;
  final String teamup;
  final String onboarding;

  UserModel({
    required this.id,
    required this.username,
    required this.name,
    required this.email,
    required this.level,
    required this.levelName,
    required this.ltrafficid,
    required this.team,
    required this.vehiclereg,
    required this.teamup,
    required this.onboarding,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] ?? 0,
    username: json['username'] ?? '',
    name: json['name'] ?? '',
    email: json['email'] ?? '',
    level: json['level'] ?? 0,
    levelName: json['level_name'] ?? '',
    ltrafficid: json['ltrafficid'] ?? '',
    team: json['team'] ?? '',
    vehiclereg: json['vehiclereg'] ?? '',
    teamup: json['teamup'] ?? '',
    onboarding: json['onboarding'] ?? '',
  );
}

// ─── Auth Me ──────────────────────────────────────────────────────────────────

class AuthMeResponseModel {
  final bool success;
  final AuthMeData? data;

  AuthMeResponseModel({required this.success, this.data});

  factory AuthMeResponseModel.fromJson(Map<String, dynamic> json) =>
      AuthMeResponseModel(
        success: json['success'] ?? false,
        data: json['data'] != null ? AuthMeData.fromJson(json['data']) : null,
      );
}

class AuthMeData {
  final int id;
  final String username;
  final String name;
  final String email;
  final int level;
  final String ltrafficid;
  final String team;
  final int iat;
  final int exp;

  AuthMeData({
    required this.id,
    required this.username,
    required this.name,
    required this.email,
    required this.level,
    required this.ltrafficid,
    required this.team,
    required this.iat,
    required this.exp,
  });

  factory AuthMeData.fromJson(Map<String, dynamic> json) => AuthMeData(
    id: json['id'] ?? 0,
    username: json['username'] ?? '',
    name: json['name'] ?? '',
    email: json['email'] ?? '',
    level: json['level'] ?? 0,
    ltrafficid: json['ltrafficid'] ?? '',
    team: json['team'] ?? '',
    iat: json['iat'] ?? 0,
    exp: json['exp'] ?? 0,
  );
}

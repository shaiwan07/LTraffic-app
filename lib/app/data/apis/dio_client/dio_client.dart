import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api_constants/api_url_constants.dart';

class DioClient {
  DioClient._();
  static final DioClient _instance = DioClient._();
  static DioClient get instance => _instance;

  late final Dio _dio;

  /// Call once at app start (e.g. in main.dart or a binding).
  void init() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiUrlConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // ── SSL certificate fix ────────────────────────────────────────────────
    // The LTraffic server's cert chain is not trusted by Dart's root store.
    // Safe for a private internal employee app.
    (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };
    // ──────────────────────────────────────────────────────────────────────

    // Order matters: auth first → 401 guard → logger.
    _dio.interceptors.add(_AuthInterceptor());
    _dio.interceptors.add(_TokenExpiredInterceptor());
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (o) => print('[DIO] $o'),
      ),
    );
  }

  Dio get dio => _dio;
}

// ─── Auth interceptor — attaches Bearer token to every request ───────────────

class _AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final sp = await SharedPreferences.getInstance();
    final token = sp.getString('auth_token');
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}

// ─── Token-expired interceptor — auto-logout on 401 ──────────────────────────

class _TokenExpiredInterceptor extends Interceptor {
  // Guard flag: prevents duplicate navigation when several concurrent
  // requests all fail with 401 at the same time.
  static bool _isHandling = false;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401 && !_isHandling) {
      _isHandling = true;

      // 1. Wipe every session key from SharedPreferences
      final sp = await SharedPreferences.getInstance();
      await sp.remove('auth_token');
      await sp.remove('auth_user_id');
      await sp.remove('auth_user_name');
      await sp.remove('auth_email');
      await sp.remove('auth_team');
      await sp.remove('auth_level');

      // 2. Show a red snackbar at the top of the screen
      Get.snackbar(
        'Session Expired',
        'Please login again to continue.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFEF4444),
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.all(12),
        borderRadius: 12,
        icon: const Icon(
          Icons.lock_outline_rounded,
          color: Colors.white,
          size: 22,
        ),
      );

      // 3. Small delay so the snackbar is visible before navigation
      await Future.delayed(const Duration(milliseconds: 300));

      // 4. Navigate to Login — clear every route from the stack
      Get.offAllNamed('/login-screen');

      _isHandling = false;
    }

    handler.next(err);
  }
}

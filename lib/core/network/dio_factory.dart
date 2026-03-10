import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import 'dio_logging_interceptor.dart';
import 'auth_interceptor.dart';
import 'token_store.dart';

/// Centralized Dio builder for authenticated and public API clients.
class DioFactory {
  DioFactory({
    this.baseUrl,
    this.logBody = false,
  });

  final String? baseUrl;
  final bool logBody;

  /// Creates client with auth handling (token injection + 401 refresh).
  Dio createAuthenticated({
    required TokenStore tokenStore,
    RefreshTokenCallback? onRefreshToken,
    Future<void> Function()? onSessionExpired,
    Map<String, dynamic> headers = const {},
  }) {
    final dio = Dio(_baseOptions(
      baseUrl: baseUrl,
      headers: headers,
    ));

    dio.interceptors.addAll([
      AuthInterceptor(
        dio: dio,
        tokenStore: tokenStore,
        onRefreshToken: onRefreshToken,
        onSessionExpired: onSessionExpired,
      ),
      DioLoggingInterceptor(logBody: _canLogBody),
    ]);

    return dio;
  }

  /// Creates client without token interceptor.
  Dio createPublic({
    Map<String, dynamic> headers = const {},
  }) {
    final dio = Dio(_baseOptions(
      baseUrl: baseUrl,
      headers: headers,
    ));

    dio.interceptors.add(
      DioLoggingInterceptor(logBody: _canLogBody),
    );

    return dio;
  }

  /// Shared transport options across all API clients.
  BaseOptions _baseOptions({
    String? baseUrl,
    Map<String, dynamic> headers = const {},
  }) {
    return BaseOptions(
      baseUrl: baseUrl ?? AppConfig.env.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
      headers: {
        'CLIENT-ID': 'WAYAQUICK',
        'CLIENT-TYPE': 'CORPORATE',
        ...headers,
      },
    );
  }

  bool get _canLogBody => !kReleaseMode && logBody;
}

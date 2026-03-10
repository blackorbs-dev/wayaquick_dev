import 'dart:async';

import 'package:dio/dio.dart';

import '../util/string_extension.dart';
import 'token_store.dart';

/// Callback that exchanges a refresh token for a fresh access token set.
typedef RefreshTokenCallback = Future<AuthTokens?> Function(String refreshToken);

/// Auth interceptor that injects bearer token and retries once on 401.
///
/// Refresh is single-flight to prevent parallel refresh calls.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required Dio dio,
    required TokenStore tokenStore,
    this.onRefreshToken,
    this.onSessionExpired,
  })  : _dio = dio,
        _tokenStore = tokenStore;

  /// Request `extra` flag to skip authorization header injection.
  static const skipAuthKey = 'skipAuth';

  /// Request `extra` flag to prevent infinite retry loops.
  static const retryKey = 'retriedWithFreshToken';

  final Dio _dio;
  final TokenStore _tokenStore;
  final RefreshTokenCallback? onRefreshToken;
  final Future<void> Function()? onSessionExpired;

  /// Tracks in-flight refresh so concurrent 401s share one refresh request.
  Future<String?>? _refreshInFlight;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.extra[skipAuthKey] == true) {
      handler.next(options);
      return;
    }

    final accessToken = await _tokenStore.readAccessToken();
    if (accessToken == null) {
      handler.next(options);
      return;
    }

    final tokenType = await _tokenStore.readTokenType();
    options.headers['authorization'] = _buildAuthorizationValue(
      tokenType: tokenType,
      token: accessToken,
    );
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final requestOptions = err.requestOptions;
    final isUnauthorized = err.response?.statusCode == 401;
    final alreadyRetried = requestOptions.extra[retryKey] == true;
    final isPublicRequest = requestOptions.extra[skipAuthKey] == true;
    final canRefresh = onRefreshToken != null;

    if (!isUnauthorized || alreadyRetried || isPublicRequest || !canRefresh) {
      handler.next(err);
      return;
    }

    final newAccessToken = await _refreshAccessTokenOnce();
    if (newAccessToken == null) {
      await _tokenStore.clear();
      await onSessionExpired?.call();
      handler.next(err);
      return;
    }

    final retriedHeaders = Map<String, dynamic>.from(requestOptions.headers);
    final tokenType = await _tokenStore.readTokenType();
    retriedHeaders['authorization'] = _buildAuthorizationValue(
      tokenType: tokenType,
      token: newAccessToken,
    );

    final retriedOptions = requestOptions.copyWith(
      headers: retriedHeaders,
      extra: {
        ...requestOptions.extra,
        retryKey: true,
      },
    );

    try {
      final response = await _dio.fetch<dynamic>(retriedOptions);
      handler.resolve(response);
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  Future<String?> _refreshAccessTokenOnce() async {
    final pending = _refreshInFlight;
    if (pending != null) return pending;

    final completer = Completer<String?>();
    _refreshInFlight = completer.future;

    try {
      final refreshToken = await _tokenStore.readRefreshToken();
      if (refreshToken.isNullOrEmpty) {
        completer.complete(null);
      } else {
        final refreshedTokens = await onRefreshToken!(refreshToken!);
        if (refreshedTokens == null || refreshedTokens.accessToken.trim().isEmpty) {
          completer.complete(null);
        } else {
          await _tokenStore.save(refreshedTokens);
          completer.complete(refreshedTokens.accessToken);
        }
      }
    } catch (_) {
      completer.complete(null);
    } finally {
      _refreshInFlight = null;
    }

    return completer.future;
  }

  String _buildAuthorizationValue({
    required String tokenType,
    required String token,
  }) {
    if (token.startsWith('Bearer ') || token.startsWith('bearer ')) {
      return token;
    }
    final normalizedType = tokenType.trim().isEmpty ? 'Bearer' : tokenType.trim();
    return '$normalizedType ${token.trim()}';
  }
}

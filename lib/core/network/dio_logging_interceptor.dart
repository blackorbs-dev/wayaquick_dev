import 'package:dio/dio.dart';
import '../logging/app_logger.dart';

/// Interceptor responsible for logging outgoing HTTP requests
/// and incoming responses.
class DioLoggingInterceptor extends Interceptor {
  /// Whether request/response bodies should be logged.
  final bool logBody;

  DioLoggingInterceptor({this.logBody = false});

  /// Logs outgoing requests.
  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) {
    AppLogger.i(
      '➡️ ${options.method} ${options.baseUrl}${options.path}',
    );

    AppLogger.d('Headers: ${options.headers}');

    if (logBody && options.data != null) {
      AppLogger.d('Body: ${options.data}');
    }

    handler.next(options);
  }

  /// Logs successful responses.
  @override
  void onResponse(
      Response response,
      ResponseInterceptorHandler handler,
      ) {
    AppLogger.i(
      '✅ ${response.statusCode} ${response.requestOptions.path}',
    );

    if (logBody && response.data != null) {
      AppLogger.d('Response: ${response.data}');
    }

    handler.next(response);
  }

  /// Logs request errors.
  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) {
    final request = err.requestOptions;

    AppLogger.e(
      '❌ ${request.method} ${request.baseUrl}${request.path}',
      error: err.message,
      stackTrace: err.stackTrace,
    );

    handler.next(err);
  }
}
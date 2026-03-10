import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart' hide Response;
import '../error/error.dart';
import '../logging/app_logger.dart';
import 'response.dart';

/// Error handling utility function.
///
/// Performs network request and maps response to domain model
Future<Response<T, NetworkError>> safeNetworkCall<T>(Future<T> Function() request) async {
  try {
    final response = await request();
    return SuccessResponse(response);
  }
  on DioException catch (e, stacktrace) {
    AppLogger.e('Dio Exception', error: e, stackTrace: stacktrace);

    if(e.type == DioExceptionType.cancel) {
      return const CancelledResponse();
    }

    final data = e.response?.data;
    final message = data is Map ? data['error']['message'] : data is String ? data : null;

    final error = switch (e.type) {
      DioExceptionType.connectionTimeout || DioExceptionType.sendTimeout || DioExceptionType.receiveTimeout =>
          NetworkError.timeout(),

      DioExceptionType.connectionError => NetworkError.internetConnection(),

      DioExceptionType.badResponse => // Server returned an error response (4xx, 5xx)
      message != null && message.trim().isNotEmpty
          ? NetworkError.message(message) : NetworkError.server(),

      _=> // May still be a connectivity issue on some devices
      e.error is SocketException
          ? NetworkError.internetConnection() : NetworkError.unknown()
    };
    return ErrorResponse(error);
  }
  on SocketException catch (e, stacktrace) {
    AppLogger.e('Socket Exception', error: e, stackTrace: stacktrace);
    return ErrorResponse(NetworkError.internetConnection());
  }
  on FormatException catch (e, stacktrace) {
    AppLogger.e('Format Exception', error: e, stackTrace: stacktrace);
    return ErrorResponse(NetworkError.serialization());
  }
  on TimeoutException catch (e, stacktrace) {
    AppLogger.e('Timeout Exception', error: e, stackTrace: stacktrace);
    return ErrorResponse(NetworkError.timeout());
  }
  on CustomException catch (e, stacktrace) {
    AppLogger.e('Custom Exception', error: e, stackTrace: stacktrace);
    return ErrorResponse(NetworkError.message(e.message));
  }
  catch (e, stacktrace) {
    AppLogger.e('Unknown Exception', error: e, stackTrace: stacktrace);
    return ErrorResponse(NetworkError.unknown());
  }
}

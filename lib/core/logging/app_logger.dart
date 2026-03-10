import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

import 'log_redactor.dart';

class AppLogger {
  AppLogger._();

  static final Logger _logger = Logger(
    level: kReleaseMode ? Level.warning : Level.debug,
    printer: PrettyPrinter(
      methodCount: kReleaseMode ? 0 : 1,
      errorMethodCount: 6,
      colors: !kReleaseMode,
      printEmojis: !kReleaseMode,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  );

  static void d(Object? message) => _logger.d(LogRedactor.redact(message));
  static void i(Object? message) => _logger.i(LogRedactor.redact(message));
  static void w(Object? message) => _logger.w(LogRedactor.redact(message));

  static void e(
      Object? message, {
        Object? error,
        StackTrace? stackTrace,
      }) {
    _logger.e(
      LogRedactor.redact(message),
      error: LogRedactor.redact(error),
      stackTrace: stackTrace,
    );
  }
}
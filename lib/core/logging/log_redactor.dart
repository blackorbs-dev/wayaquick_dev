/// Utility responsible for sanitizing sensitive data from logs.
class LogRedactor {
  static final _tokenLike = RegExp(r'(Bearer\s+)?[A-Za-z0-9\-_]+\.[A-Za-z0-9\-_]+\.[A-Za-z0-9\-_]+'); // JWT-ish
  static final _digits = RegExp(r'\b\d{10,}\b'); // long numbers (BVN/card-like), coarse but useful

  static Object? redact(Object? input) {
    if (input == null) return null;
    final s = input.toString();

    var out = s
        .replaceAll(_tokenLike, '[REDACTED_TOKEN]')
        .replaceAll(_digits, '[REDACTED_NUMBER]');

    // Add more patterns as you discover leaks (emails, phone numbers, etc.)
    return out;
  }
}
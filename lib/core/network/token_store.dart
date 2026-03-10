import 'package:wayaquick/core/util/string_extension.dart';

import '../constants/store_keys.dart';
import '../storage/secure_datastore.dart';

/// Access/refresh token bundle used by auth and refresh flows.
class AuthTokens {
  const AuthTokens({
    required this.accessToken,
    this.refreshToken,
    this.tokenType = 'Bearer',
  });

  final String accessToken;
  final String? refreshToken;
  final String tokenType;
}

/// Reads and writes auth tokens in secure storage.
class TokenStore {
  const TokenStore(this._secureStorage);

  final SecureDataStore _secureStorage;

  /// Returns null when no access token is available.
  Future<String?> readAccessToken() async {
    final token = await _secureStorage.read(StoreKeys.accessToken);
    if (token.isNullOrEmpty) return null;
    return token;
  }

  /// Returns null when no refresh token is available.
  Future<String?> readRefreshToken() async {
    final token = await _secureStorage.read(StoreKeys.refreshToken);
    if (token.isNullOrEmpty) return null;
    return token;
  }

  /// Defaults to `Bearer` if token type was never persisted.
  Future<String> readTokenType() async {
    final tokenType = await _secureStorage.read(StoreKeys.tokenType);
    if (tokenType.isNullOrEmpty) return 'Bearer';
    return tokenType!;
  }

  /// Persists current token state after login/refresh.
  Future<void> save(AuthTokens tokens) async {
    await _secureStorage.write(StoreKeys.accessToken, tokens.accessToken);
    await _secureStorage.write(StoreKeys.tokenType, tokens.tokenType);

    if (!tokens.refreshToken.isNullOrEmpty) {
      await _secureStorage.write(StoreKeys.refreshToken, tokens.refreshToken!);
    }
  }

  /// Clears all persisted auth credentials.
  Future<void> clear() async {
    await _secureStorage.delete(StoreKeys.accessToken);
    await _secureStorage.delete(StoreKeys.refreshToken);
    await _secureStorage.delete(StoreKeys.tokenType);
  }
}

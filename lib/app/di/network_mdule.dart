import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wayaquick/core/network/dio_factory.dart';
import 'package:wayaquick/core/network/token_store.dart';

import 'local_module.dart';

/// Token persistence abstraction used by networking layer.
final tokenStoreProvider = Provider((ref) {
  return TokenStore(ref.watch(secureStorageProvider));
});

/// Factory provider used to construct all Dio clients.
final dioFactoryProvider = Provider((ref) {
  return DioFactory();
});

/// Authenticated Dio instance for protected endpoints.
final authedDioProvider = Provider((ref) {
  return ref.watch(dioFactoryProvider).createAuthenticated(
    tokenStore: ref.watch(tokenStoreProvider),
    // onRefreshToken: , TODO: implement refresh flow and pass callback here
    // onSessionExpired: , TODO: implement session expiration handling and pass callback here
  );
});

/// Public Dio instance for unauthenticated endpoints.
final publicDioProvider = Provider((ref) {
  return ref.watch(dioFactoryProvider).createPublic();
});
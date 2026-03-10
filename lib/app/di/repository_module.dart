import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wayaquick/app/di/network_mdule.dart';
import 'package:wayaquick/features/auth/data/local/auth_cache_store.dart';
import 'package:wayaquick/features/auth/data/network/auth_remote_data_source.dart';
import 'package:wayaquick/features/auth/data/network/auth_service.dart';
import 'package:wayaquick/features/auth/data/repository/auth_repository_impl.dart';
import 'package:wayaquick/features/auth/domain/repository/auth_repository.dart';

final authCacheStoreProvider = Provider<AuthCacheStore>((ref) {
  return AuthCacheStore();
});

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthService(ref.watch(authedDioProvider));
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.watch(authRemoteDataSourceProvider));
});

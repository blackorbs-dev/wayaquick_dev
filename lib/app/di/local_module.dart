import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wayaquick/core/storage/secure_datastore.dart';
import 'package:wayaquick/core/storage/secure_datastore_impl.dart';

/// Single source of truth for encrypted key-value storage.
final secureStorageProvider = Provider<SecureDataStore>((ref) {
  return SecureDataStoreImpl();
});
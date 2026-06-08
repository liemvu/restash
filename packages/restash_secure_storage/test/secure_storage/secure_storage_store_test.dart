import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restash_secure_storage/restash_secure_storage.dart';
import 'package:restash_test/restash_test.dart';

class VaultStoreContext extends VaultTestContext<SecureStorageVaultStore> {
  VaultStoreContext(super.generator);

  @override
  Future<SecureStorageVaultStore> newStore() {
    return newSecureStorageVaultStore();
  }
}

class CacheStoreContext extends CacheTestContext<SecureStorageCacheStore> {
  CacheStoreContext(super.generator);

  @override
  Future<SecureStorageCacheStore> newStore() {
    return newSecureStorageCacheStore();
  }
}

void main() async {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    FlutterSecureStorage.setMockInitialValues({});
  });

  testStore((generator) => VaultStoreContext(generator));
  testStore((generator) => CacheStoreContext(generator));
  testVault((generator) => VaultStoreContext(generator));
  testCache((generator) => CacheStoreContext(generator));
}

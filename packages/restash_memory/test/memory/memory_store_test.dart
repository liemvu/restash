import 'package:restash_memory/restash_memory.dart';
import 'package:restash_test/restash_test.dart';

class VaultStoreContext extends VaultTestContext<MemoryVaultStore> {
  VaultStoreContext(super.generator);

  @override
  Future<MemoryVaultStore> newStore() {
    return newMemoryVaultStore();
  }
}

class CacheStoreContext extends CacheTestContext<MemoryCacheStore> {
  CacheStoreContext(super.generator);

  @override
  Future<MemoryCacheStore> newStore() {
    return newMemoryCacheStore();
  }
}

void main() async {
  testStore((generator) => VaultStoreContext(generator));
  testStore((generator) => CacheStoreContext(generator));
  testVault((generator) => VaultStoreContext(generator));
  testCache((generator) => CacheStoreContext(generator));
}

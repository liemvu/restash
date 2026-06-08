# restash

A maintained fork of the [`stash`](https://github.com/ivoleitao/stash) caching
and storage abstraction for Dart and Flutter.

`stash` is an excellent key-value store abstraction with plain and cache-driven
semantics, but its packages have not been published since 2024-04 and pin older
constraints (e.g. `flutter_secure_storage ^9`) that block dependency upgrades in
downstream apps. `restash` is a drop-in fork that tracks upstream and relaxes
those constraints so it can be used with current Flutter SDKs.

## Packages

| Package | Description |
|---|---|
| [`restash`](packages/restash) | Core key-value store abstraction (cache + vault semantics). |
| [`restash_memory`](packages/restash_memory) | In-memory storage backend. |
| [`restash_objectbox`](packages/restash_objectbox) | ObjectBox persistent storage backend. |
| [`restash_secure_storage`](packages/restash_secure_storage) | `flutter_secure_storage`-backed store (uses `flutter_secure_storage 10`). |
| [`restash_test`](packages/restash_test) | Shared conformance test harness for backends. |

## Relationship to `stash`

`restash` is API-compatible with `stash 5.2.0`. Migrating is a package-name swap:

```dart
// before
import 'package:stash/stash_api.dart';
import 'package:stash_secure_storage/stash_secure_storage.dart';

// after
import 'package:restash/restash_api.dart';
import 'package:restash_secure_storage/restash_secure_storage.dart';
```

Changes from upstream `5.2.0`:

- `restash_secure_storage`: `flutter_secure_storage ^9` → `^10`.
- Cross-package constraints re-pinned to the `restash` family at `^1.0.0`.

## Development

This is a [pub workspace](https://dart.dev/tools/pub/workspaces) managed with
[Melos](https://melos.invertase.dev/).

```bash
flutter pub get          # resolves the whole workspace
melos run analyze
melos run test
```

## Credits & license

Originally authored by Ivo Leitão as the `stash` family of packages. `restash`
preserves the original MIT license and copyright; see [LICENSE](LICENSE).

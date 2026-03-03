import 'dart:typed_data';

/// Zeroes all bytes in [data] in place.
///
/// Pure Dart implementation using [Uint8List.fillRange].
/// The Dart VM does not relocate Uint8List backing stores, so this
/// is effective for erasing key material.
///
/// For hardened production builds, consider substituting with a native
/// FFI call to `sodium_memzero` which is resistant to compiler
/// dead-store elimination.
void memZero(Uint8List data) {
  data.fillRange(0, data.length, 0);
}

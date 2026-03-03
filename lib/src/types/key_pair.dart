import 'dart:typed_data';

import 'package:meta/meta.dart';

/// An asymmetric key pair used by a wallet account.
///
/// Always contains a [publicKey]. The [privateKey] is present for full-access
/// accounts but is `null` for read-only projections. Callers should use
/// `memZero` to erase [privateKey] bytes when they are no longer needed.
@immutable
class KeyPair {
  /// Creates a [KeyPair].
  ///
  /// [publicKey] is required. [privateKey] may be omitted for read-only
  /// use cases.
  const KeyPair({required this.publicKey, this.privateKey});

  /// The raw public key bytes.
  final Uint8List publicKey;

  /// The raw private key bytes, or `null` if this is a public-only key pair.
  final Uint8List? privateKey;

  @override
  String toString() =>
      'KeyPair(publicKey: ${publicKey.length} bytes, '
      'privateKey: '
      '${privateKey == null ? "null" : "${privateKey!.length} bytes"})';
}

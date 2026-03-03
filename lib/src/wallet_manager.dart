import 'dart:typed_data';

import 'package:bip39/bip39.dart' as bip39;
import 'package:meta/meta.dart';
import 'package:wdk_wallet_flutter/src/memory.dart';
import 'package:wdk_wallet_flutter/src/types/fee_rates.dart';
import 'package:wdk_wallet_flutter/src/wallet_account.dart';

/// Optional configuration applied to a [WalletManager] instance.
class WalletConfig {
  /// Creates a [WalletConfig].
  ///
  /// [transferMaxFee] – if set, the manager or its accounts may enforce this
  /// as the upper-bound fee (in the chain's smallest unit) for transfers.
  const WalletConfig({this.transferMaxFee});

  /// Maximum fee (in the chain's smallest unit) allowed for a transfer,
  /// or `null` to leave uncapped.
  final BigInt? transferMaxFee;
}

/// Abstract base for chain-specific wallet managers.
///
/// A [WalletManager] is constructed from a BIP-39 mnemonic phrase or raw seed
/// bytes and is responsible for deriving [WalletAccount]s, managing their
/// lifecycle, and providing chain-level information such as fee rates.
///
/// Subclasses must implement [getAccount], [getAccountByPath], and
/// [getFeeRates] for their target blockchain.
///
/// Call [dispose] when the manager is no longer needed to securely erase
/// seed material from memory and clean up derived accounts.
abstract class WalletManager {
  /// Creates a [WalletManager] from either a BIP-39 mnemonic [String] or
  /// raw seed bytes ([Uint8List] of 16–64 bytes).
  ///
  /// Throws [ArgumentError] if the seed is invalid.
  WalletManager(dynamic seed, [this.config = const WalletConfig()])
      : _seed = _resolveSeed(seed);

  @protected
  final Uint8List _seed;

  @protected
  final WalletConfig config;

  /// Cache of previously derived accounts, keyed by derivation path or index.
  @protected
  final Map<String, WalletAccount> accounts = {};

  /// The raw seed bytes backing this manager.
  Uint8List get seed => _seed;

  /// Derives (or returns a cached) account at the given BIP-44 [index].
  ///
  /// Index `0` is the default account.
  Future<WalletAccount> getAccount([int index = 0]);

  /// Derives (or returns a cached) account for the given HD derivation [path]
  /// (e.g. `"m/44'/60'/0'/0/0"`).
  Future<WalletAccount> getAccountByPath(String path);

  /// Retrieves the current network fee rates.
  Future<FeeRates> getFeeRates();

  /// Disposes all derived accounts and securely zeroes the seed material.
  ///
  /// After calling [dispose], this manager must not be used again.
  void dispose() {
    for (final account in accounts.values) {
      account.dispose();
    }
    accounts.clear();
    memZero(_seed);
  }

  /// Generates a random BIP-39 mnemonic phrase.
  ///
  /// [wordCount] must be `12` (128-bit entropy) or `24` (256-bit entropy).
  static String getRandomSeedPhrase({int wordCount = 12}) {
    final strength = wordCount == 24 ? 256 : 128;
    return bip39.generateMnemonic(strength: strength);
  }

  /// Returns `true` if [seedPhrase] is a valid BIP-39 mnemonic.
  static bool isValidSeedPhrase(String seedPhrase) {
    return bip39.validateMnemonic(seedPhrase);
  }

  static Uint8List _resolveSeed(dynamic seed) {
    if (seed is Uint8List) {
      if (seed.length < 16 || seed.length > 64) {
        throw ArgumentError('Seed bytes must be between 16 and 64 bytes.');
      }
      return Uint8List.fromList(seed);
    }
    if (seed is String) {
      if (!bip39.validateMnemonic(seed)) {
        throw ArgumentError('Invalid BIP-39 mnemonic.');
      }
      return bip39.mnemonicToSeed(seed);
    }
    throw ArgumentError('Seed must be a String (mnemonic) or Uint8List.');
  }
}

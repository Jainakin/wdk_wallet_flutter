import 'package:wdk_wallet_flutter/src/errors.dart';
import 'package:wdk_wallet_flutter/src/types/key_pair.dart';
import 'package:wdk_wallet_flutter/src/types/transaction.dart';
import 'package:wdk_wallet_flutter/src/types/transfer.dart';
import 'package:wdk_wallet_flutter/src/wallet_account_read_only.dart';

/// A full-access blockchain account that can sign messages and submit
/// transactions.
///
/// [WalletAccount] extends [WalletAccountReadOnly] with write operations
/// such as signing, sending transactions, and token transfers. Chain-specific
/// implementations must override every method they support; calling an
/// unimplemented method throws [NotImplementedError].
///
/// Obtain instances via `WalletManager.getAccount` or
/// `WalletManager.getAccountByPath`.
abstract class WalletAccount extends WalletAccountReadOnly {
  /// The BIP-44 index of this account within its parent wallet manager.
  int get index;

  /// The HD derivation path used to derive this account
  /// (e.g. `"m/44'/60'/0'/0/0"`).
  String get path;

  /// The public/private key pair for this account.
  KeyPair get keyPair;

  /// Signs [message] and returns the signature as a hex-encoded string.
  ///
  /// Throws [NotImplementedError] if the chain implementation does not
  /// override this method.
  Future<String> sign(String message) {
    throw NotImplementedError('sign');
  }

  /// Broadcasts a raw [Transaction] to the network.
  ///
  /// Returns a [TransactionResult] containing the on-chain hash and fee paid.
  /// Throws [NotImplementedError] if not implemented by the subclass.
  Future<TransactionResult> sendTransaction(Transaction tx) {
    throw NotImplementedError('sendTransaction');
  }

  /// Transfers a token amount according to [options].
  ///
  /// Returns a [TransferResult] with the transaction hash and fee.
  /// Throws [NotImplementedError] if not implemented by the subclass.
  Future<TransferResult> transfer(TransferOptions options) {
    throw NotImplementedError('transfer');
  }

  /// Returns a [WalletAccountReadOnly] projection of this account,
  /// stripping private-key access while retaining read capabilities.
  WalletAccountReadOnly toReadOnlyAccount() {
    throw NotImplementedError('toReadOnlyAccount');
  }

  /// Securely disposes of key material held by this account.
  ///
  /// After calling [dispose], this account must not be used again.
  void dispose();
}

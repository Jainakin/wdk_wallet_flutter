import 'package:wdk_wallet_flutter/src/errors.dart';
import 'package:wdk_wallet_flutter/src/types/transaction.dart';
import 'package:wdk_wallet_flutter/src/types/transfer.dart';

/// A read-only view of a blockchain account.
///
/// [WalletAccountReadOnly] exposes balance queries, signature verification,
/// and fee estimation without access to private keys. This makes it safe to
/// pass to protocol adapters and UI layers that should not be able to sign
/// or broadcast transactions.
///
/// Chain-specific implementations must override every method they support;
/// calling an unimplemented method throws [NotImplementedError].
abstract class WalletAccountReadOnly {
  /// Creates a [WalletAccountReadOnly].
  ///
  /// If [address] is provided, [getAddress] returns it directly.
  /// Otherwise, subclasses must override [getAddress].
  WalletAccountReadOnly([String? address]) : _address = address;

  final String? _address;

  /// Returns the on-chain address for this account.
  ///
  /// If a static address was supplied at construction it is returned
  /// immediately; otherwise the subclass implementation is called.
  Future<String> getAddress() async {
    if (_address != null) return _address;
    throw NotImplementedError('getAddress');
  }

  /// Verifies that [signature] is a valid signature of [message] produced
  /// by this account's key.
  ///
  /// Returns `true` if the signature is valid.
  Future<bool> verify(String message, String signature) {
    throw NotImplementedError('verify');
  }

  /// Returns the native-token balance for this account in the chain's
  /// smallest unit (e.g. wei, satoshi).
  Future<BigInt> getBalance() {
    throw NotImplementedError('getBalance');
  }

  /// Returns the balance of the token at [tokenAddress] held by this account,
  /// in the token's smallest unit.
  Future<BigInt> getTokenBalance(String tokenAddress) {
    throw NotImplementedError('getTokenBalance');
  }

  /// Estimates the fee for sending [tx] without broadcasting it.
  ///
  /// Returns a [TransactionQuote] with the estimated fee.
  Future<TransactionQuote> quoteSendTransaction(Transaction tx) {
    throw NotImplementedError('quoteSendTransaction');
  }

  /// Estimates the fee for a token transfer described by [options]
  /// without executing it.
  ///
  /// Returns a [TransferQuote] with the estimated fee.
  Future<TransferQuote> quoteTransfer(TransferOptions options) {
    throw NotImplementedError('quoteTransfer');
  }

  /// Fetches the receipt for the transaction identified by [hash],
  /// or `null` if the transaction has not been mined yet.
  Future<TransactionReceipt?> getTransactionReceipt(String hash) {
    throw NotImplementedError('getTransactionReceipt');
  }
}

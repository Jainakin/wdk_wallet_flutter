import 'package:meta/meta.dart';

/// A raw blockchain transaction to be sent via
/// `WalletAccount.sendTransaction`.
///
/// Represents the minimal fields common to all chains: a destination address
/// and a value in the chain's smallest unit (e.g. wei, satoshi).
@immutable
class Transaction {
  /// Creates a [Transaction] sending [value] to [to].
  const Transaction({required this.to, required this.value});

  /// The destination address.
  final String to;

  /// The amount to send, in the chain's smallest unit.
  final BigInt value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Transaction && to == other.to && value == other.value;

  @override
  int get hashCode => Object.hash(to, value);

  @override
  String toString() => 'Transaction(to: $to, value: $value)';
}

/// The result of a successfully broadcast transaction.
@immutable
class TransactionResult {
  /// Creates a [TransactionResult].
  const TransactionResult({required this.hash, required this.fee});

  /// The on-chain transaction hash.
  final String hash;

  /// The fee actually paid, in the chain's smallest unit.
  final BigInt fee;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionResult && hash == other.hash && fee == other.fee;

  @override
  int get hashCode => Object.hash(hash, fee);

  @override
  String toString() => 'TransactionResult(hash: $hash, fee: $fee)';
}

/// A fee estimate for a transaction that has not yet been broadcast.
@immutable
class TransactionQuote {
  /// Creates a [TransactionQuote].
  const TransactionQuote({required this.fee});

  /// The estimated fee, in the chain's smallest unit.
  final BigInt fee;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionQuote && fee == other.fee;

  @override
  int get hashCode => fee.hashCode;

  @override
  String toString() => 'TransactionQuote(fee: $fee)';
}

/// On-chain receipt for a mined transaction.
@immutable
class TransactionReceipt {
  /// Creates a [TransactionReceipt].
  const TransactionReceipt({required this.hash, this.data});

  /// The on-chain transaction hash.
  final String hash;

  /// Optional chain-specific receipt data (e.g. logs, status, gas used).
  final Map<String, dynamic>? data;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionReceipt && hash == other.hash;

  @override
  int get hashCode => hash.hashCode;

  @override
  String toString() => 'TransactionReceipt(hash: $hash)';
}

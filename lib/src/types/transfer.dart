import 'package:meta/meta.dart';

/// Parameters for a token transfer executed via
/// `WalletAccount.transfer`.
@immutable
class TransferOptions {
  /// Creates a [TransferOptions].
  ///
  /// * [token] – the token contract address (or native-token identifier).
  /// * [recipient] – the destination address.
  /// * [amount] – the amount to transfer, in the token's smallest unit.
  const TransferOptions({
    required this.token,
    required this.recipient,
    required this.amount,
  });

  /// The token contract address, or a chain-specific identifier for the
  /// native token.
  final String token;

  /// The destination address.
  final String recipient;

  /// The amount to transfer, in the token's smallest unit.
  final BigInt amount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransferOptions &&
          token == other.token &&
          recipient == other.recipient &&
          amount == other.amount;

  @override
  int get hashCode => Object.hash(token, recipient, amount);

  @override
  String toString() =>
      'TransferOptions(token: $token, recipient: $recipient, '
      'amount: $amount)';
}

/// The result of a successfully executed token transfer.
@immutable
class TransferResult {
  /// Creates a [TransferResult].
  const TransferResult({required this.hash, required this.fee});

  /// The on-chain transaction hash.
  final String hash;

  /// The fee actually paid, in the chain's smallest unit.
  final BigInt fee;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransferResult && hash == other.hash && fee == other.fee;

  @override
  int get hashCode => Object.hash(hash, fee);

  @override
  String toString() => 'TransferResult(hash: $hash, fee: $fee)';
}

/// A fee estimate for a token transfer that has not yet been executed.
@immutable
class TransferQuote {
  /// Creates a [TransferQuote].
  const TransferQuote({required this.fee});

  /// The estimated fee, in the chain's smallest unit.
  final BigInt fee;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransferQuote && fee == other.fee;

  @override
  int get hashCode => fee.hashCode;

  @override
  String toString() => 'TransferQuote(fee: $fee)';
}

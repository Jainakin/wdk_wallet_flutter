import 'package:meta/meta.dart';

/// Parameters for supplying (depositing) tokens into a lending pool
/// via `LendingProtocol.supply`.
@immutable
class SupplyOptions {
  /// Creates a [SupplyOptions].
  ///
  /// * [token] – the token to supply.
  /// * [amount] – the amount to supply, in the token's smallest unit.
  /// * [onBehalfOf] – optional address to credit. If `null`, the sender
  ///   is credited.
  const SupplyOptions({
    required this.token,
    required this.amount,
    this.onBehalfOf,
  });

  /// The token contract address (or native-token identifier) to supply.
  final String token;

  /// The amount to supply, in the token's smallest unit.
  final BigInt amount;

  /// If set, the supply is credited to this address instead of the sender.
  final String? onBehalfOf;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SupplyOptions &&
          token == other.token &&
          amount == other.amount &&
          onBehalfOf == other.onBehalfOf;

  @override
  int get hashCode => Object.hash(token, amount, onBehalfOf);
}

/// Parameters for withdrawing tokens from a lending pool
/// via `LendingProtocol.withdraw`.
@immutable
class WithdrawOptions {
  /// Creates a [WithdrawOptions].
  ///
  /// * [token] – the token to withdraw.
  /// * [amount] – the amount to withdraw, in the token's smallest unit.
  /// * [to] – optional recipient. If `null`, tokens go to the sender.
  const WithdrawOptions({
    required this.token,
    required this.amount,
    this.to,
  });

  /// The token contract address (or native-token identifier) to withdraw.
  final String token;

  /// The amount to withdraw, in the token's smallest unit.
  final BigInt amount;

  /// If set, withdrawn tokens are sent to this address instead of the sender.
  final String? to;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WithdrawOptions &&
          token == other.token &&
          amount == other.amount &&
          to == other.to;

  @override
  int get hashCode => Object.hash(token, amount, to);
}

/// Parameters for borrowing tokens from a lending pool
/// via `LendingProtocol.borrow`.
@immutable
class BorrowOptions {
  /// Creates a [BorrowOptions].
  ///
  /// * [token] – the token to borrow.
  /// * [amount] – the amount to borrow, in the token's smallest unit.
  /// * [onBehalfOf] – optional address whose collateral backs the loan.
  ///   If `null`, the sender's collateral is used.
  const BorrowOptions({
    required this.token,
    required this.amount,
    this.onBehalfOf,
  });

  /// The token contract address (or native-token identifier) to borrow.
  final String token;

  /// The amount to borrow, in the token's smallest unit.
  final BigInt amount;

  /// If set, the borrow is taken against this address's collateral.
  final String? onBehalfOf;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BorrowOptions &&
          token == other.token &&
          amount == other.amount &&
          onBehalfOf == other.onBehalfOf;

  @override
  int get hashCode => Object.hash(token, amount, onBehalfOf);
}

/// Parameters for repaying an outstanding borrow position
/// via `LendingProtocol.repay`.
@immutable
class RepayOptions {
  /// Creates a [RepayOptions].
  ///
  /// * [token] – the token to repay.
  /// * [amount] – the amount to repay, in the token's smallest unit.
  /// * [onBehalfOf] – optional address whose debt is being repaid.
  ///   If `null`, the sender's own debt is repaid.
  const RepayOptions({
    required this.token,
    required this.amount,
    this.onBehalfOf,
  });

  /// The token contract address (or native-token identifier) to repay.
  final String token;

  /// The amount to repay, in the token's smallest unit.
  final BigInt amount;

  /// If set, this address's debt is repaid instead of the sender's.
  final String? onBehalfOf;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RepayOptions &&
          token == other.token &&
          amount == other.amount &&
          onBehalfOf == other.onBehalfOf;

  @override
  int get hashCode => Object.hash(token, amount, onBehalfOf);
}

/// The result of a successfully executed lending operation (supply,
/// withdraw, borrow, or repay).
@immutable
class LendingResult {
  /// Creates a [LendingResult].
  const LendingResult({required this.hash, required this.fee});

  /// The on-chain transaction hash.
  final String hash;

  /// The fee actually paid, in the chain's smallest unit.
  final BigInt fee;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LendingResult &&
          hash == other.hash &&
          fee == other.fee;

  @override
  int get hashCode => Object.hash(hash, fee);
}

/// A fee estimate for a lending operation that has not yet been executed.
@immutable
class LendingQuote {
  /// Creates a [LendingQuote].
  const LendingQuote({required this.fees});

  /// The available quote entries.
  final List<LendingQuoteEntry> fees;
}

/// A single fee entry within a [LendingQuote].
@immutable
class LendingQuoteEntry {
  /// Creates a [LendingQuoteEntry].
  const LendingQuoteEntry({required this.fee});

  /// The estimated fee, in the chain's smallest unit.
  final BigInt fee;
}

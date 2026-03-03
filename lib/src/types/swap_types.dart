import 'package:meta/meta.dart';

/// Parameters for a token swap executed via `SwapProtocol.swap`.
///
/// Exactly one of [tokenInAmount] or [tokenOutAmount] must be provided:
/// * Set [tokenInAmount] for an "exact-input" swap (spend exactly
///   this much).
/// * Set [tokenOutAmount] for an "exact-output" swap (receive exactly
///   this much).
@immutable
class SwapOptions {
  /// Creates a [SwapOptions].
  ///
  /// Exactly one of [tokenInAmount] or [tokenOutAmount] must be non-null.
  const SwapOptions({
    required this.tokenIn,
    required this.tokenOut,
    this.to,
    this.tokenInAmount,
    this.tokenOutAmount,
  }) : assert(
         (tokenInAmount != null) != (tokenOutAmount != null),
         'Exactly one of tokenInAmount or tokenOutAmount '
         'must be provided.',
       );

  /// The contract address (or native-token identifier) of the token being sold.
  final String tokenIn;

  /// The contract address (or native-token identifier) of the token
  /// being bought.
  final String tokenOut;

  /// Optional recipient address. If `null`, proceeds go to the sender.
  final String? to;

  /// Exact amount of [tokenIn] to sell, in the token's smallest unit.
  /// Mutually exclusive with [tokenOutAmount].
  final BigInt? tokenInAmount;

  /// Exact amount of [tokenOut] to receive, in the token's smallest unit.
  /// Mutually exclusive with [tokenInAmount].
  final BigInt? tokenOutAmount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SwapOptions &&
          tokenIn == other.tokenIn &&
          tokenOut == other.tokenOut &&
          to == other.to &&
          tokenInAmount == other.tokenInAmount &&
          tokenOutAmount == other.tokenOutAmount;

  @override
  int get hashCode => Object.hash(
        tokenIn,
        tokenOut,
        to,
        tokenInAmount,
        tokenOutAmount,
      );

  @override
  String toString() =>
      'SwapOptions(tokenIn: $tokenIn, tokenOut: $tokenOut)';
}

/// The result of a successfully executed token swap.
@immutable
class SwapResult {
  /// Creates a [SwapResult].
  const SwapResult({
    required this.hash,
    required this.fee,
    required this.tokenInAmount,
    required this.tokenOutAmount,
  });

  /// The on-chain transaction hash.
  final String hash;

  /// The fee actually paid, in the chain's smallest unit.
  final BigInt fee;

  /// The amount of the input token that was spent.
  final BigInt tokenInAmount;

  /// The amount of the output token that was received.
  final BigInt tokenOutAmount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SwapResult &&
          hash == other.hash &&
          fee == other.fee &&
          tokenInAmount == other.tokenInAmount &&
          tokenOutAmount == other.tokenOutAmount;

  @override
  int get hashCode =>
      Object.hash(hash, fee, tokenInAmount, tokenOutAmount);

  @override
  String toString() => 'SwapResult(hash: $hash, fee: $fee)';
}

/// A fee and rate estimate for a swap that has not yet been executed.
///
/// Contains one or more [SwapQuoteEntry] items representing different
/// routes or fee tiers offered by the DEX.
@immutable
class SwapQuote {
  /// Creates a [SwapQuote].
  const SwapQuote({required this.fees});

  /// The available quote entries (routes / fee tiers).
  final List<SwapQuoteEntry> fees;

  @override
  String toString() => 'SwapQuote(entries: ${fees.length})';
}

/// A single route/fee-tier entry within a [SwapQuote].
@immutable
class SwapQuoteEntry {
  /// Creates a [SwapQuoteEntry].
  const SwapQuoteEntry({
    required this.fee,
    required this.tokenInAmount,
    required this.tokenOutAmount,
  });

  /// The estimated fee for this route, in the chain's smallest unit.
  final BigInt fee;

  /// The estimated input token amount for this route.
  final BigInt tokenInAmount;

  /// The estimated output token amount for this route.
  final BigInt tokenOutAmount;
}

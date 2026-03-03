import 'package:meta/meta.dart';

/// Parameters for a cross-chain bridge transfer executed via
/// `BridgeProtocol.bridge`.
@immutable
class BridgeOptions {
  /// Creates a [BridgeOptions].
  ///
  /// * [targetChain] – identifier of the destination chain.
  /// * [recipient] – the destination address on the target chain.
  /// * [token] – the token contract address (or native-token identifier).
  /// * [amount] – the amount to bridge, in the token's smallest unit.
  const BridgeOptions({
    required this.targetChain,
    required this.recipient,
    required this.token,
    required this.amount,
  });

  /// Identifier of the destination chain (e.g. chain ID or network name).
  final String targetChain;

  /// The destination address on [targetChain].
  final String recipient;

  /// The token contract address, or a chain-specific identifier for the
  /// native token.
  final String token;

  /// The amount to bridge, in the token's smallest unit.
  final BigInt amount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BridgeOptions &&
          targetChain == other.targetChain &&
          recipient == other.recipient &&
          token == other.token &&
          amount == other.amount;

  @override
  int get hashCode =>
      Object.hash(targetChain, recipient, token, amount);

  @override
  String toString() =>
      'BridgeOptions(targetChain: $targetChain, '
      'token: $token, amount: $amount)';
}

/// The result of a successfully executed bridge transfer.
@immutable
class BridgeResult {
  /// Creates a [BridgeResult].
  const BridgeResult({
    required this.hash,
    required this.fee,
    required this.bridgeFee,
  });

  /// The on-chain transaction hash on the source chain.
  final String hash;

  /// The network gas/transaction fee paid, in the chain's smallest unit.
  final BigInt fee;

  /// The fee charged by the bridge protocol, in the chain's smallest unit.
  final BigInt bridgeFee;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BridgeResult &&
          hash == other.hash &&
          fee == other.fee &&
          bridgeFee == other.bridgeFee;

  @override
  int get hashCode => Object.hash(hash, fee, bridgeFee);

  @override
  String toString() =>
      'BridgeResult(hash: $hash, fee: $fee, '
      'bridgeFee: $bridgeFee)';
}

/// A fee estimate for a bridge operation that has not yet been executed.
///
/// Contains one or more [BridgeQuoteEntry] items representing different
/// routes or bridge providers.
@immutable
class BridgeQuote {
  /// Creates a [BridgeQuote].
  const BridgeQuote({required this.fees});

  /// The available quote entries.
  final List<BridgeQuoteEntry> fees;

  @override
  String toString() => 'BridgeQuote(entries: ${fees.length})';
}

/// A single route entry within a [BridgeQuote].
@immutable
class BridgeQuoteEntry {
  /// Creates a [BridgeQuoteEntry].
  const BridgeQuoteEntry({
    required this.fee,
    required this.bridgeFee,
  });

  /// The estimated network fee for this route, in the chain's smallest unit.
  final BigInt fee;

  /// The estimated bridge-protocol fee for this route, in the chain's
  /// smallest unit.
  final BigInt bridgeFee;
}

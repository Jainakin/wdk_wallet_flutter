import 'package:meta/meta.dart';

/// Current network fee rates returned by `WalletManager.getFeeRates`.
///
/// Values are expressed in the chain's native fee unit (e.g. sat/vB for
/// Bitcoin, wei for EVM gas price).
@immutable
class FeeRates {
  /// Creates a [FeeRates] with [normal] and [fast] tiers.
  const FeeRates({required this.normal, required this.fast});

  /// Fee rate for standard confirmation speed.
  final BigInt normal;

  /// Fee rate for expedited confirmation.
  final BigInt fast;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FeeRates && normal == other.normal && fast == other.fast;

  @override
  int get hashCode => Object.hash(normal, fast);

  @override
  String toString() => 'FeeRates(normal: $normal, fast: $fast)';
}

import 'package:meta/meta.dart';
import 'package:wdk_wallet_flutter/src/errors.dart';
import 'package:wdk_wallet_flutter/src/types/bridge_types.dart';
import 'package:wdk_wallet_flutter/src/wallet_account_read_only.dart';

/// Optional configuration for a [BridgeProtocol] instance.
class BridgeProtocolConfig {
  /// Creates a [BridgeProtocolConfig].
  ///
  /// [bridgeMaxFee] – if set, the protocol may reject or cap bridge
  /// operations whose estimated fee exceeds this value (in the chain's
  /// smallest unit).
  const BridgeProtocolConfig({this.bridgeMaxFee});

  /// Maximum fee (in the chain's smallest unit) allowed for a bridge
  /// operation, or `null` to leave uncapped.
  final BigInt? bridgeMaxFee;
}

/// Abstract base for cross-chain bridge protocol adapters.
///
/// Implementations wrap a specific bridge provider and expose a uniform API
/// for quoting and executing cross-chain asset transfers via a
/// [WalletAccountReadOnly].
///
/// Subclasses must override [bridge] and [quoteBridge]; calling an
/// unimplemented method throws [NotImplementedError].
abstract class BridgeProtocol {
  /// Creates a [BridgeProtocol] bound to [account].
  BridgeProtocol(this.account, [this.config = const BridgeProtocolConfig()]);

  @protected
  final WalletAccountReadOnly account;

  @protected
  final BridgeProtocolConfig config;

  /// Executes a cross-chain bridge transfer described by [options].
  ///
  /// Returns a [BridgeResult] containing the transaction hash, network fee,
  /// and bridge-specific fee.
  Future<BridgeResult> bridge(BridgeOptions options) {
    throw NotImplementedError('bridge');
  }

  /// Estimates fees for a bridge operation described by [options]
  /// without executing it.
  ///
  /// Returns a [BridgeQuote] with one or more fee entries.
  Future<BridgeQuote> quoteBridge(BridgeOptions options) {
    throw NotImplementedError('quoteBridge');
  }
}

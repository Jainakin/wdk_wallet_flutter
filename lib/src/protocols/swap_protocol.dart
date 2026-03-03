import 'package:meta/meta.dart';
import 'package:wdk_wallet_flutter/src/errors.dart';
import 'package:wdk_wallet_flutter/src/types/swap_types.dart';
import 'package:wdk_wallet_flutter/src/wallet_account_read_only.dart';

/// Optional configuration for a [SwapProtocol] instance.
class SwapProtocolConfig {
  /// Creates a [SwapProtocolConfig].
  ///
  /// [swapMaxFee] – if set, the protocol may reject or cap swaps whose
  /// estimated fee exceeds this value (in the chain's smallest unit).
  const SwapProtocolConfig({this.swapMaxFee});

  /// Maximum fee (in the chain's smallest unit) allowed for a swap,
  /// or `null` to leave uncapped.
  final BigInt? swapMaxFee;
}

/// Abstract base for DEX / token-swap protocol adapters.
///
/// Implementations wrap a specific on-chain DEX (e.g. Uniswap, Jupiter) and
/// expose a uniform API for quoting and executing token swaps via a
/// [WalletAccountReadOnly].
///
/// Subclasses must override [swap] and [quoteSwap]; calling an unimplemented
/// method throws [NotImplementedError].
abstract class SwapProtocol {
  /// Creates a [SwapProtocol] bound to [account].
  SwapProtocol(this.account, [this.config = const SwapProtocolConfig()]);

  @protected
  final WalletAccountReadOnly account;

  @protected
  final SwapProtocolConfig config;

  /// Executes a token swap described by [options].
  ///
  /// Returns a [SwapResult] containing the transaction hash, fee, and
  /// the actual input/output token amounts.
  Future<SwapResult> swap(SwapOptions options) {
    throw NotImplementedError('swap');
  }

  /// Estimates fees and expected token amounts for a swap described by
  /// [options] without executing it.
  ///
  /// Returns a [SwapQuote] with one or more fee/amount entries.
  Future<SwapQuote> quoteSwap(SwapOptions options) {
    throw NotImplementedError('quoteSwap');
  }
}

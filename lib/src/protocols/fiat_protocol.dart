import 'package:meta/meta.dart';
import 'package:wdk_wallet_flutter/src/errors.dart';
import 'package:wdk_wallet_flutter/src/types/fiat_types.dart';
import 'package:wdk_wallet_flutter/src/wallet_account_read_only.dart';

/// Abstract base for fiat on-ramp / off-ramp protocol adapters.
///
/// Implementations wrap a specific fiat gateway (e.g. MoonPay, Transak) and
/// expose a uniform API for buying crypto with fiat, selling crypto for fiat,
/// and querying supported assets, currencies, and countries.
///
/// The optional [account] is used when the provider needs an on-chain
/// address for deposits or refunds.
///
/// Subclasses must override the methods they support; calling an
/// unimplemented method throws [NotImplementedError].
abstract class FiatProtocol {
  /// Creates a [FiatProtocol], optionally bound to [account].
  FiatProtocol([this.account]);

  @protected
  final WalletAccountReadOnly? account;

  /// Estimates the exchange rate and fees for a crypto purchase described
  /// by [options] without initiating it.
  Future<FiatQuote> quoteBuy(BuyOptions options) {
    throw NotImplementedError('quoteBuy');
  }

  /// Initiates a crypto purchase described by [options].
  ///
  /// Returns a [BuyResult] containing a URL the user should open to
  /// complete the payment flow.
  Future<BuyResult> buy(BuyOptions options) {
    throw NotImplementedError('buy');
  }

  /// Estimates the exchange rate and fees for a crypto sale described
  /// by [options] without initiating it.
  Future<FiatQuote> quoteSell(SellOptions options) {
    throw NotImplementedError('quoteSell');
  }

  /// Initiates a crypto sale described by [options].
  ///
  /// Returns a [SellResult] containing a URL the user should open to
  /// complete the sale flow.
  Future<SellResult> sell(SellOptions options) {
    throw NotImplementedError('sell');
  }

  /// Retrieves the current status and details of a fiat transaction
  /// identified by [txId].
  Future<FiatTransactionDetail> getTransactionDetail(String txId) {
    throw NotImplementedError('getTransactionDetail');
  }

  /// Returns the list of crypto assets supported by this fiat provider.
  Future<List<SupportedCryptoAsset>> getSupportedCryptoAssets() {
    throw NotImplementedError('getSupportedCryptoAssets');
  }

  /// Returns the list of fiat currencies supported by this fiat provider.
  Future<List<SupportedFiatCurrency>> getSupportedFiatCurrencies() {
    throw NotImplementedError('getSupportedFiatCurrencies');
  }

  /// Returns the list of countries supported by this fiat provider,
  /// including whether buy and/or sell operations are allowed in each.
  Future<List<SupportedCountry>> getSupportedCountries() {
    throw NotImplementedError('getSupportedCountries');
  }
}

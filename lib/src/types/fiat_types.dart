import 'package:meta/meta.dart';

/// The lifecycle status of a fiat on-ramp or off-ramp transaction.
enum FiatTransactionStatus { inProgress, failed, completed }

/// Parameters for buying crypto with fiat via `FiatProtocol.buy`.
///
/// Exactly one of [cryptoAmount] or [fiatAmount] must be provided:
/// * Set [cryptoAmount] to buy a specific amount of crypto.
/// * Set [fiatAmount] to spend a specific amount of fiat.
@immutable
class BuyOptions {
  /// Creates a [BuyOptions].
  ///
  /// Exactly one of [cryptoAmount] or [fiatAmount] must be non-null.
  const BuyOptions({
    required this.cryptoAsset,
    required this.fiatCurrency,
    this.recipient,
    this.cryptoAmount,
    this.fiatAmount,
  }) : assert(
         (cryptoAmount != null) != (fiatAmount != null),
         'Exactly one of cryptoAmount or fiatAmount '
         'must be provided.',
       );

  /// The crypto asset code to purchase (e.g. `"BTC"`, `"USDT_TRX"`).
  final String cryptoAsset;

  /// The fiat currency code to pay with (e.g. `"USD"`, `"EUR"`).
  final String fiatCurrency;

  /// Optional recipient address. If `null`, the account bound to the
  /// `FiatProtocol` is used.
  final String? recipient;

  /// Exact crypto amount to buy, in the asset's smallest unit.
  /// Mutually exclusive with [fiatAmount].
  final BigInt? cryptoAmount;

  /// Exact fiat amount to spend, in the currency's smallest unit (e.g. cents).
  /// Mutually exclusive with [cryptoAmount].
  final BigInt? fiatAmount;
}

/// The result of initiating a crypto purchase.
@immutable
class BuyResult {
  /// Creates a [BuyResult].
  const BuyResult({required this.buyUrl});

  /// A URL the user should open to complete the fiat payment flow.
  final String buyUrl;
}

/// Parameters for selling crypto for fiat via `FiatProtocol.sell`.
///
/// Exactly one of [cryptoAmount] or [fiatAmount] must be provided:
/// * Set [cryptoAmount] to sell a specific amount of crypto.
/// * Set [fiatAmount] to receive a specific amount of fiat.
@immutable
class SellOptions {
  /// Creates a [SellOptions].
  ///
  /// Exactly one of [cryptoAmount] or [fiatAmount] must be non-null.
  const SellOptions({
    required this.cryptoAsset,
    required this.fiatCurrency,
    this.refundAddress,
    this.cryptoAmount,
    this.fiatAmount,
  }) : assert(
         (cryptoAmount != null) != (fiatAmount != null),
         'Exactly one of cryptoAmount or fiatAmount '
         'must be provided.',
       );

  /// The crypto asset code to sell (e.g. `"BTC"`, `"USDT_TRX"`).
  final String cryptoAsset;

  /// The fiat currency code to receive (e.g. `"USD"`, `"EUR"`).
  final String fiatCurrency;

  /// Optional address to receive a refund if the sale fails.
  final String? refundAddress;

  /// Exact crypto amount to sell, in the asset's smallest unit.
  /// Mutually exclusive with [fiatAmount].
  final BigInt? cryptoAmount;

  /// Exact fiat amount to receive, in the currency's smallest unit.
  /// Mutually exclusive with [cryptoAmount].
  final BigInt? fiatAmount;
}

/// The result of initiating a crypto sale.
@immutable
class SellResult {
  /// Creates a [SellResult].
  const SellResult({required this.sellUrl});

  /// A URL the user should open to complete the sale flow.
  final String sellUrl;
}

/// A price/fee quote for a fiat buy or sell operation.
@immutable
class FiatQuote {
  /// Creates a [FiatQuote].
  const FiatQuote({
    required this.cryptoAmount,
    required this.fiatAmount,
    required this.fee,
    required this.rate,
  });

  /// The crypto amount involved, in the asset's smallest unit.
  final BigInt cryptoAmount;

  /// The fiat amount involved, in the currency's smallest unit.
  final BigInt fiatAmount;

  /// The total fee charged by the provider, in the fiat currency's
  /// smallest unit.
  final BigInt fee;

  /// The exchange rate as a human-readable string (e.g. `"63521.50"`).
  final String rate;
}

/// Status and details of a completed or in-progress fiat transaction.
@immutable
class FiatTransactionDetail {
  /// Creates a [FiatTransactionDetail].
  const FiatTransactionDetail({
    required this.status,
    required this.cryptoAsset,
    required this.fiatCurrency,
  });

  /// Current lifecycle status of the transaction.
  final FiatTransactionStatus status;

  /// The crypto asset involved in the transaction.
  final String cryptoAsset;

  /// The fiat currency involved in the transaction.
  final String fiatCurrency;
}

/// A crypto asset supported by a `FiatProtocol` provider.
@immutable
class SupportedCryptoAsset {
  /// Creates a [SupportedCryptoAsset].
  const SupportedCryptoAsset({
    required this.code,
    required this.networkCode,
    required this.decimals,
    this.name,
  });

  /// Unique asset code used by the provider (e.g. `"BTC"`, `"USDT_TRX"`).
  final String code;

  /// Network or chain identifier (e.g. `"ethereum"`, `"tron"`).
  final String networkCode;

  /// Number of decimal places for the asset's smallest unit.
  final int decimals;

  /// Optional human-readable name (e.g. `"Bitcoin"`).
  final String? name;
}

/// A fiat currency supported by a `FiatProtocol` provider.
@immutable
class SupportedFiatCurrency {
  /// Creates a [SupportedFiatCurrency].
  const SupportedFiatCurrency({
    required this.code,
    required this.decimals,
    this.name,
  });

  /// ISO 4217 currency code (e.g. `"USD"`, `"EUR"`).
  final String code;

  /// Number of decimal places for the currency's smallest unit.
  final int decimals;

  /// Optional human-readable name (e.g. `"US Dollar"`).
  final String? name;
}

/// A country supported by a `FiatProtocol` provider.
@immutable
class SupportedCountry {
  /// Creates a [SupportedCountry].
  const SupportedCountry({
    required this.code,
    required this.isBuyAllowed,
    required this.isSellAllowed,
    this.name,
  });

  /// ISO 3166-1 alpha-2 country code (e.g. `"US"`, `"DE"`).
  final String code;

  /// Whether crypto purchases are available in this country.
  final bool isBuyAllowed;

  /// Whether crypto sales are available in this country.
  final bool isSellAllowed;

  /// Optional human-readable country name.
  final String? name;
}

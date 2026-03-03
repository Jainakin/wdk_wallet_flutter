# Changelog

All notable changes to `wdk_wallet_flutter` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## 1.0.0-beta.1

- Initial Dart implementation of the Wallet Development Kit base layer.
- Introduced `WalletManager`, `WalletAccount`, and `WalletAccountReadOnly`
  abstractions.
- Added protocol base classes: `SwapProtocol`, `BridgeProtocol`,
  `LendingProtocol`, and `FiatProtocol`.
- Added shared types for transactions, transfers, fees, key pairs, and
  protocol-specific results/quotes.


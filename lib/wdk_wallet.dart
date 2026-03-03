/// Base classes for the Wallet Development Kit (WDK).
///
/// This package provides the abstract foundation that every chain-specific
/// wallet module extends. It defines the unified interface for wallet
/// operations, account management, and protocol integration.
library wdk_wallet_flutter;

export 'src/errors.dart';
export 'src/memory.dart';
export 'src/protocols/bridge_protocol.dart';
export 'src/protocols/fiat_protocol.dart';
export 'src/protocols/lending_protocol.dart';
export 'src/protocols/swap_protocol.dart';
export 'src/types/bridge_types.dart';
export 'src/types/fee_rates.dart';
export 'src/types/fiat_types.dart';
export 'src/types/key_pair.dart';
export 'src/types/lending_types.dart';
export 'src/types/swap_types.dart';
export 'src/types/transaction.dart';
export 'src/types/transfer.dart';
export 'src/wallet_account.dart';
export 'src/wallet_account_read_only.dart';
export 'src/wallet_manager.dart';

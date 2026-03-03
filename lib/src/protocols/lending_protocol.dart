import 'package:meta/meta.dart';
import 'package:wdk_wallet_flutter/src/errors.dart';
import 'package:wdk_wallet_flutter/src/types/lending_types.dart';
import 'package:wdk_wallet_flutter/src/wallet_account_read_only.dart';

/// Abstract base for DeFi lending/borrowing protocol adapters.
///
/// Implementations wrap a specific lending protocol (e.g. Aave, Compound) and
/// expose a uniform API for supplying, withdrawing, borrowing, and repaying
/// assets via a [WalletAccountReadOnly].
///
/// Subclasses must override the methods they support; calling an
/// unimplemented method throws [NotImplementedError].
abstract class LendingProtocol {
  /// Creates a [LendingProtocol] bound to [account].
  LendingProtocol(this.account);

  @protected
  final WalletAccountReadOnly account;

  /// Supplies (deposits) tokens into the lending pool.
  ///
  /// Returns a [LendingResult] with the transaction hash and fee.
  Future<LendingResult> supply(SupplyOptions options) {
    throw NotImplementedError('supply');
  }

  /// Estimates the fee for a supply operation without executing it.
  Future<LendingQuote> quoteSupply(SupplyOptions options) {
    throw NotImplementedError('quoteSupply');
  }

  /// Withdraws previously supplied tokens from the lending pool.
  ///
  /// Returns a [LendingResult] with the transaction hash and fee.
  Future<LendingResult> withdraw(WithdrawOptions options) {
    throw NotImplementedError('withdraw');
  }

  /// Estimates the fee for a withdraw operation without executing it.
  Future<LendingQuote> quoteWithdraw(WithdrawOptions options) {
    throw NotImplementedError('quoteWithdraw');
  }

  /// Borrows tokens from the lending pool against supplied collateral.
  ///
  /// Returns a [LendingResult] with the transaction hash and fee.
  Future<LendingResult> borrow(BorrowOptions options) {
    throw NotImplementedError('borrow');
  }

  /// Estimates the fee for a borrow operation without executing it.
  Future<LendingQuote> quoteBorrow(BorrowOptions options) {
    throw NotImplementedError('quoteBorrow');
  }

  /// Repays an outstanding borrow position.
  ///
  /// Returns a [LendingResult] with the transaction hash and fee.
  Future<LendingResult> repay(RepayOptions options) {
    throw NotImplementedError('repay');
  }

  /// Estimates the fee for a repay operation without executing it.
  Future<LendingQuote> quoteRepay(RepayOptions options) {
    throw NotImplementedError('quoteRepay');
  }
}

import 'package:test/test.dart';
import 'package:wdk_wallet_flutter/wdk_wallet.dart';

class _MockReadOnlyAccount extends WalletAccountReadOnly {
  _MockReadOnlyAccount() : super('0xMock');
}

class _TestSwapProtocol extends SwapProtocol {
  _TestSwapProtocol(super.account);
}

class _TestBridgeProtocol extends BridgeProtocol {
  _TestBridgeProtocol(super.account);
}

class _TestLendingProtocol extends LendingProtocol {
  _TestLendingProtocol(super.account);
}

class _TestFiatProtocol extends FiatProtocol {
  _TestFiatProtocol() : super();
}

void main() {
  late WalletAccountReadOnly mockAccount;

  setUp(() {
    mockAccount = _MockReadOnlyAccount();
  });

  group('SwapProtocol', () {
    test('swap throws NotImplementedError', () {
      final protocol = _TestSwapProtocol(mockAccount);
      expect(
        () => protocol.swap(
          SwapOptions(
            tokenIn: 'A',
            tokenOut: 'B',
            tokenInAmount: BigInt.one,
          ),
        ),
        throwsA(isA<NotImplementedError>()),
      );
    });

    test('quoteSwap throws NotImplementedError', () {
      final protocol = _TestSwapProtocol(mockAccount);
      expect(
        () => protocol.quoteSwap(
          SwapOptions(
            tokenIn: 'A',
            tokenOut: 'B',
            tokenInAmount: BigInt.one,
          ),
        ),
        throwsA(isA<NotImplementedError>()),
      );
    });
  });

  group('BridgeProtocol', () {
    test('bridge throws NotImplementedError', () {
      final protocol = _TestBridgeProtocol(mockAccount);
      expect(
        () => protocol.bridge(
          BridgeOptions(
            targetChain: 'eth',
            recipient: '0x1',
            token: 'USDT',
            amount: BigInt.from(100),
          ),
        ),
        throwsA(isA<NotImplementedError>()),
      );
    });
  });

  group('LendingProtocol', () {
    test('supply throws NotImplementedError', () {
      final protocol = _TestLendingProtocol(mockAccount);
      expect(
        () => protocol.supply(
          SupplyOptions(
            token: 'USDT',
            amount: BigInt.from(100),
          ),
        ),
        throwsA(isA<NotImplementedError>()),
      );
    });

    test('withdraw throws NotImplementedError', () {
      final protocol = _TestLendingProtocol(mockAccount);
      expect(
        () => protocol.withdraw(
          WithdrawOptions(
            token: 'USDT',
            amount: BigInt.from(100),
          ),
        ),
        throwsA(isA<NotImplementedError>()),
      );
    });

    test('borrow throws NotImplementedError', () {
      final protocol = _TestLendingProtocol(mockAccount);
      expect(
        () => protocol.borrow(
          BorrowOptions(
            token: 'USDT',
            amount: BigInt.from(100),
          ),
        ),
        throwsA(isA<NotImplementedError>()),
      );
    });

    test('repay throws NotImplementedError', () {
      final protocol = _TestLendingProtocol(mockAccount);
      expect(
        () => protocol.repay(
          RepayOptions(
            token: 'USDT',
            amount: BigInt.from(100),
          ),
        ),
        throwsA(isA<NotImplementedError>()),
      );
    });
  });

  group('FiatProtocol', () {
    test('buy throws NotImplementedError', () {
      final protocol = _TestFiatProtocol();
      expect(
        () => protocol.buy(
          BuyOptions(
            cryptoAsset: 'USDT',
            fiatCurrency: 'USD',
            fiatAmount: BigInt.from(100),
          ),
        ),
        throwsA(isA<NotImplementedError>()),
      );
    });

    test('getSupportedCryptoAssets throws', () {
      final protocol = _TestFiatProtocol();
      expect(
        protocol.getSupportedCryptoAssets,
        throwsA(isA<NotImplementedError>()),
      );
    });
  });
}

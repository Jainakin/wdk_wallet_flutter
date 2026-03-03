import 'package:test/test.dart';
import 'package:wdk_wallet_flutter/wdk_wallet.dart';

void main() {
  group('Transaction', () {
    test('equality', () {
      final a = Transaction(to: '0x1', value: BigInt.from(100));
      final b = Transaction(to: '0x1', value: BigInt.from(100));
      final c = Transaction(to: '0x2', value: BigInt.from(100));
      expect(a, equals(b));
      expect(a, isNot(equals(c)));
    });

    test('hashCode consistent with equality', () {
      final a = Transaction(to: '0x1', value: BigInt.from(100));
      final b = Transaction(to: '0x1', value: BigInt.from(100));
      expect(a.hashCode, equals(b.hashCode));
    });
  });

  group('TransferOptions', () {
    test('equality', () {
      final a = TransferOptions(
        token: 'USDT',
        recipient: '0x1',
        amount: BigInt.from(50),
      );
      final b = TransferOptions(
        token: 'USDT',
        recipient: '0x1',
        amount: BigInt.from(50),
      );
      expect(a, equals(b));
    });
  });

  group('SwapOptions', () {
    test('assert rejects both amounts null', () {
      expect(
        () => SwapOptions(tokenIn: 'A', tokenOut: 'B'),
        throwsA(isA<AssertionError>()),
      );
    });

    test('assert rejects both amounts non-null', () {
      expect(
        () => SwapOptions(
          tokenIn: 'A',
          tokenOut: 'B',
          tokenInAmount: BigInt.one,
          tokenOutAmount: BigInt.two,
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('accepts tokenInAmount only', () {
      final opts = SwapOptions(
        tokenIn: 'A',
        tokenOut: 'B',
        tokenInAmount: BigInt.one,
      );
      expect(opts.tokenInAmount, equals(BigInt.one));
      expect(opts.tokenOutAmount, isNull);
    });
  });

  group('FeeRates', () {
    test('equality', () {
      final a = FeeRates(
        normal: BigInt.from(10),
        fast: BigInt.from(20),
      );
      final b = FeeRates(
        normal: BigInt.from(10),
        fast: BigInt.from(20),
      );
      expect(a, equals(b));
    });
  });

  group('BridgeOptions', () {
    test('equality', () {
      final a = BridgeOptions(
        targetChain: 'eth',
        recipient: '0x1',
        token: 'USDT',
        amount: BigInt.from(100),
      );
      final b = BridgeOptions(
        targetChain: 'eth',
        recipient: '0x1',
        token: 'USDT',
        amount: BigInt.from(100),
      );
      expect(a, equals(b));
    });
  });
}

import 'dart:typed_data';

import 'package:test/test.dart';
import 'package:wdk_wallet_flutter/wdk_wallet.dart';

class _ReadOnlyTestAccount extends WalletAccountReadOnly {
  _ReadOnlyTestAccount([super.address]);
}

class _FullTestAccount extends WalletAccount {
  @override
  int get index => 0;

  @override
  String get path => "m/44'/0'/0'/0/0";

  @override
  KeyPair get keyPair => KeyPair(publicKey: Uint8List(33));

  @override
  void dispose() {}
}

void main() {
  group('WalletAccountReadOnly', () {
    test('getAddress returns provided address', () async {
      final account = _ReadOnlyTestAccount('0xABC');
      expect(await account.getAddress(), equals('0xABC'));
    });

    test('getAddress throws when no address provided', () async {
      final account = _ReadOnlyTestAccount();
      expect(
        account.getAddress,
        throwsA(isA<NotImplementedError>()),
      );
    });

    test('unimplemented methods throw NotImplementedError', () {
      final account = _ReadOnlyTestAccount();
      expect(
        () => account.verify('msg', 'sig'),
        throwsA(isA<NotImplementedError>()),
      );
      expect(
        account.getBalance,
        throwsA(isA<NotImplementedError>()),
      );
      expect(
        () => account.getTokenBalance('0x123'),
        throwsA(isA<NotImplementedError>()),
      );
    });
  });

  group('WalletAccount', () {
    test('exposes index, path, and keyPair', () {
      final account = _FullTestAccount();
      expect(account.index, equals(0));
      expect(account.path, equals("m/44'/0'/0'/0/0"));
      expect(account.keyPair.publicKey.length, equals(33));
    });

    test('unimplemented methods throw NotImplementedError', () {
      final account = _FullTestAccount();
      expect(
        () => account.sign('message'),
        throwsA(isA<NotImplementedError>()),
      );
      expect(
        () => account.sendTransaction(
          Transaction(to: '0x1', value: BigInt.one),
        ),
        throwsA(isA<NotImplementedError>()),
      );
      expect(
        () => account.transfer(
          TransferOptions(
            token: '0x1',
            recipient: '0x2',
            amount: BigInt.one,
          ),
        ),
        throwsA(isA<NotImplementedError>()),
      );
      expect(
        account.toReadOnlyAccount,
        throwsA(isA<NotImplementedError>()),
      );
    });
  });
}

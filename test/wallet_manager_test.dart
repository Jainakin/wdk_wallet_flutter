import 'dart:typed_data';

import 'package:test/test.dart';
import 'package:wdk_wallet_flutter/wdk_wallet.dart';

class _TestAccount extends WalletAccount {
  _TestAccount(this._index, this._path, this._keyPair);

  final int _index;
  final String _path;
  final KeyPair _keyPair;

  @override
  int get index => _index;

  @override
  String get path => _path;

  @override
  KeyPair get keyPair => _keyPair;

  bool disposed = false;

  @override
  void dispose() {
    disposed = true;
  }
}

class _TestWalletManager extends WalletManager {
  _TestWalletManager(super.seed);

  @override
  Future<WalletAccount> getAccount([int index = 0]) async {
    final key = index.toString();
    if (accounts.containsKey(key)) return accounts[key]!;
    final account = _TestAccount(
      index,
      "m/44'/0'/$index'/0/0",
      KeyPair(publicKey: Uint8List(33)),
    );
    accounts[key] = account;
    return account;
  }

  @override
  Future<WalletAccount> getAccountByPath(String path) async {
    if (accounts.containsKey(path)) return accounts[path]!;
    final account = _TestAccount(
      0,
      path,
      KeyPair(publicKey: Uint8List(33)),
    );
    accounts[path] = account;
    return account;
  }

  @override
  Future<FeeRates> getFeeRates() async {
    return FeeRates(normal: BigInt.from(10), fast: BigInt.from(20));
  }
}

void main() {
  const validMnemonic = 'abandon abandon abandon abandon abandon abandon '
      'abandon abandon abandon abandon abandon about';

  group('WalletManager', () {
    group('seed resolution', () {
      test('accepts valid mnemonic', () {
        final manager = _TestWalletManager(validMnemonic);
        expect(manager.seed.length, equals(64));
      });

      test('accepts raw Uint8List seed', () {
        final rawSeed = Uint8List(32);
        final manager = _TestWalletManager(rawSeed);
        expect(manager.seed.length, equals(32));
      });

      test('rejects invalid mnemonic', () {
        expect(
          () => _TestWalletManager('invalid mnemonic phrase'),
          throwsArgumentError,
        );
      });

      test('rejects too-short Uint8List', () {
        expect(
          () => _TestWalletManager(Uint8List(8)),
          throwsArgumentError,
        );
      });

      test('rejects too-long Uint8List', () {
        expect(
          () => _TestWalletManager(Uint8List(65)),
          throwsArgumentError,
        );
      });

      test('rejects non-string non-Uint8List', () {
        expect(
          () => _TestWalletManager(42),
          throwsArgumentError,
        );
      });

      test('makes a defensive copy of Uint8List seed', () {
        final rawSeed = Uint8List.fromList(List.filled(32, 0xAA));
        final manager = _TestWalletManager(rawSeed);
        rawSeed[0] = 0;
        expect(manager.seed[0], equals(0xAA));
      });
    });

    group('static helpers', () {
      test('getRandomSeedPhrase returns 12 words by default', () {
        final phrase = WalletManager.getRandomSeedPhrase();
        expect(phrase.split(' ').length, equals(12));
        expect(WalletManager.isValidSeedPhrase(phrase), isTrue);
      });

      test('getRandomSeedPhrase returns 24 words when requested', () {
        final phrase = WalletManager.getRandomSeedPhrase(wordCount: 24);
        expect(phrase.split(' ').length, equals(24));
        expect(WalletManager.isValidSeedPhrase(phrase), isTrue);
      });

      test('isValidSeedPhrase rejects garbage', () {
        expect(
          WalletManager.isValidSeedPhrase('not a seed phrase'),
          isFalse,
        );
      });
    });

    group('account management', () {
      test('getAccount caches by index', () async {
        final manager = _TestWalletManager(validMnemonic);
        final a1 = await manager.getAccount();
        final a2 = await manager.getAccount();
        expect(identical(a1, a2), isTrue);
      });

      test('getAccount returns distinct for different indexes', () async {
        final manager = _TestWalletManager(validMnemonic);
        final a0 = await manager.getAccount();
        final a1 = await manager.getAccount(1);
        expect(identical(a0, a1), isFalse);
      });
    });

    group('dispose', () {
      test('zeroes seed and disposes accounts', () async {
        final manager = _TestWalletManager(validMnemonic);
        final account = await manager.getAccount() as _TestAccount;

        manager.dispose();

        expect(
          manager.seed.every((b) => b == 0),
          isTrue,
        );
        expect(account.disposed, isTrue);
      });
    });
  });
}

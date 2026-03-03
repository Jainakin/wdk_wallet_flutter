import 'package:test/test.dart';
import 'package:wdk_wallet_flutter/wdk_wallet.dart';

void main() {
  group('NotImplementedError', () {
    test('toString includes method name', () {
      final error = NotImplementedError('sign');
      expect(error.toString(), contains('sign'));
    });
  });

  group('WdkError', () {
    test('toString includes message', () {
      final error = WdkError('something went wrong');
      expect(error.toString(), contains('something went wrong'));
    });
  });
}

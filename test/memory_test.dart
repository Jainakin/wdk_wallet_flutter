import 'dart:typed_data';

import 'package:test/test.dart';
import 'package:wdk_wallet_flutter/wdk_wallet.dart';

void main() {
  group('memZero', () {
    test('zeroes all bytes', () {
      final data = Uint8List.fromList([1, 2, 3, 4, 5]);
      memZero(data);
      expect(data, equals(Uint8List(5)));
    });

    test('handles empty list', () {
      final data = Uint8List(0);
      memZero(data);
      expect(data, isEmpty);
    });

    test('handles large buffer', () {
      final data = Uint8List(1024);
      for (var i = 0; i < data.length; i++) {
        data[i] = i % 256;
      }
      memZero(data);
      expect(data.every((b) => b == 0), isTrue);
    });
  });
}

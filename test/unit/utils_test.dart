import 'package:flutter_test/flutter_test.dart';
import 'package:table_next_pro/core/utils/pin_hasher.dart';

void main() {
  group('PinHasher', () {
    test('verifies the right PIN only', () {
      final hash = PinHasher.hash(userId: 'u1', pin: '4821');
      expect(PinHasher.verify(userId: 'u1', pin: '4821', expectedHash: hash), isTrue);
      expect(PinHasher.verify(userId: 'u1', pin: '4822', expectedHash: hash), isFalse);
      expect(PinHasher.verify(userId: 'u2', pin: '4821', expectedHash: hash), isFalse);
    });

    test('rejects weak PINs', () {
      expect(PinHasher.validate('1111'), isNotNull);
      expect(PinHasher.validate('1234'), isNotNull);
      expect(PinHasher.validate('4821'), isNull);
    });
  });
}

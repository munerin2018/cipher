// ロジック（logic.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:cipher/app/logic.dart';
import 'package:cipher/app/models.dart';

void main() {
  group('シーザー暗号', () {
    test('+3 で abc → def', () {
      expect(caesarShift('abc', 3), 'def');
    });
    test('大文字も同様、記号は変わらない', () {
      expect(caesarShift('ABC!', 1), 'BCD!');
    });
    test('末尾は巡回する（xyz +3 → abc）', () {
      expect(caesarShift('xyz', 3), 'abc');
    });
    test('負のずらしで戻る', () {
      expect(caesarShift('def', -3), 'abc');
    });
    test('暗号化→復号で元に戻る', () {
      const text = 'Hello, World!';
      final enc = transform(CipherMethod.caesar, text, 5, true);
      final dec = transform(CipherMethod.caesar, enc, 5, false);
      expect(dec, text);
    });
  });

  group('ROT13', () {
    test('2回かけると元に戻る', () {
      const text = 'Flutter';
      final once = transform(CipherMethod.rot13, text, 0, true);
      final twice = transform(CipherMethod.rot13, once, 0, true);
      expect(twice, text);
    });
    test('a → n', () {
      expect(caesarShift('a', 13), 'n');
    });
  });

  group('アトバシュ', () {
    test('a↔z, b↔y', () {
      expect(atbash('abc'), 'zyx');
      expect(atbash('ABC'), 'ZYX');
    });
    test('2回かけると元に戻る', () {
      expect(atbash(atbash('Hello')), 'Hello');
    });
  });

  group('総当たり', () {
    test('25通り返る', () {
      final all = bruteForceCaesar('abc');
      expect(all.length, 25);
      expect(all[3], 'def');
    });
  });
}

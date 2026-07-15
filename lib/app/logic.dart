// =============================================================
// logic.dart
// 暗号解読ツールの計算部分（純粋なロジック）。
//   ・シーザー暗号（文字をずらす）
//   ・ROT13・アトバシュ
//   ・シーザーの総当たり（全25通り）
// アルファベット以外（数字・記号・日本語）はそのまま残します。
// Flutter に依存しないので、test/logic_test.dart で検証できます。
// =============================================================

import 'models.dart';

const int _a = 97; // 'a'
const int _z = 122; // 'z'
const int _aUpper = 65; // 'A'
const int _zUpper = 90; // 'Z'

// シーザー暗号：各アルファベットを shift だけ後ろへずらす。
// shift が負やとても大きくても、26で正規化して扱う。
String caesarShift(String text, int shift) {
  // 0〜25 に正規化（負の数でも正しく回るように）
  final s = ((shift % 26) + 26) % 26;
  final buffer = StringBuffer();

  for (final code in text.codeUnits) {
    if (code >= _a && code <= _z) {
      // 小文字
      buffer.writeCharCode(_a + (code - _a + s) % 26);
    } else if (code >= _aUpper && code <= _zUpper) {
      // 大文字
      buffer.writeCharCode(_aUpper + (code - _aUpper + s) % 26);
    } else {
      // アルファベット以外はそのまま
      buffer.writeCharCode(code);
    }
  }
  return buffer.toString();
}

// アトバシュ：A↔Z, B↔Y … と逆順に置き換える。
String atbash(String text) {
  final buffer = StringBuffer();
  for (final code in text.codeUnits) {
    if (code >= _a && code <= _z) {
      buffer.writeCharCode(_a + (_z - code));
    } else if (code >= _aUpper && code <= _zUpper) {
      buffer.writeCharCode(_aUpper + (_zUpper - code));
    } else {
      buffer.writeCharCode(code);
    }
  }
  return buffer.toString();
}

// 方式と「暗号化/復号」を指定して変換する。
//   encrypt=false（復号）のとき、シーザーは逆方向にずらす。
//   ROT13・アトバシュは暗号化と復号が同じ処理。
String transform(CipherMethod method, String text, int shift, bool encrypt) {
  switch (method) {
    case CipherMethod.caesar:
      return caesarShift(text, encrypt ? shift : -shift);
    case CipherMethod.rot13:
      return caesarShift(text, 13);
    case CipherMethod.atbash:
      return atbash(text);
  }
}

// シーザーの総当たり：shift 1〜25 をすべて適用した結果を返す。
// 戻り値は「ずらした数 → 結果文字列」のマップ。
Map<int, String> bruteForceCaesar(String text) {
  final result = <int, String>{};
  for (int s = 1; s < 26; s++) {
    result[s] = caesarShift(text, s);
  }
  return result;
}

// =============================================================
// models.dart
// 暗号解読ツールのデータと固定値。
//   ・暗号化/復号の計算は logic.dart
//   ・画面は cipher_screen.dart
// に分けています。
// =============================================================

// 暗号方式。
//   caesar … シーザー暗号（指定文字数ずらす）
//   rot13  … ROT13（13文字ずらす。暗号化と復号が同じ）
//   atbash … アトバシュ（A↔Z, B↔Y … と逆順に置換）
enum CipherMethod { caesar, rot13, atbash }

extension CipherMethodLabel on CipherMethod {
  String get label {
    switch (this) {
      case CipherMethod.caesar:
        return 'シーザー暗号';
      case CipherMethod.rot13:
        return 'ROT13';
      case CipherMethod.atbash:
        return 'アトバシュ';
    }
  }
}

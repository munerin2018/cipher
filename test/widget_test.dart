// 画面が表示されることを確認する簡単なテストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:cipher/main.dart';

void main() {
  testWidgets('タイトルと方式チップが表示される', (WidgetTester tester) async {
    await tester.pumpWidget(const CipherApp());
    await tester.pump();

    expect(find.text('暗号解読'), findsOneWidget);
    expect(find.text('シーザー暗号'), findsWidgets);
  });
}

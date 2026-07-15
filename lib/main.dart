// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、ツール画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'app/cipher_screen.dart';

void main() {
  runApp(const CipherApp());
}

class CipherApp extends StatelessWidget {
  const CipherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '暗号解読',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const CipherScreen(),
    );
  }
}

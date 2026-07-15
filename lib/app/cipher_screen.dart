// =============================================================
// cipher_screen.dart
// 暗号解読ツール本体（画面・入力・出力）。
//   ・テキストと方式（シーザー/ROT13/アトバシュ）を選んで暗号化・復号
//   ・シーザーはずらす数をスライダーで指定
//   ・シーザーの総当たり（25通り）を一覧表示して解読を補助
// 計算は logic.dart に分けています。
// =============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'logic.dart';
import 'models.dart';

class CipherScreen extends StatefulWidget {
  const CipherScreen({super.key});

  @override
  State<CipherScreen> createState() => _CipherScreenState();
}

class _CipherScreenState extends State<CipherScreen> {
  final TextEditingController _input =
      TextEditingController(text: 'Hello, World!');

  CipherMethod _method = CipherMethod.caesar;
  int _shift = 3;
  bool _encrypt = true; // true=暗号化 / false=復号

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final output =
        transform(_method, _input.text, _shift, _encrypt);

    return Scaffold(
      appBar: AppBar(title: const Text('暗号解読')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 入力
            TextField(
              controller: _input,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: '入力テキスト',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),

            // 方式の選択
            const Text('方式', style: TextStyle(fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: CipherMethod.values.map((m) {
                return ChoiceChip(
                  label: Text(m.label),
                  selected: _method == m,
                  onSelected: (_) => setState(() => _method = m),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),

            // 暗号化/復号の切替（シーザーのみ意味がある）
            Row(
              children: [
                const Text('動作：'),
                const SizedBox(width: 8),
                ToggleButtons(
                  isSelected: [_encrypt, !_encrypt],
                  onPressed: (i) => setState(() => _encrypt = i == 0),
                  borderRadius: BorderRadius.circular(8),
                  children: const [
                    Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text('暗号化')),
                    Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Text('復号')),
                  ],
                ),
              ],
            ),

            // シーザーのときだけ、ずらす数のスライダー
            if (_method == CipherMethod.caesar) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Text('ずらす数：$_shift'),
                  Expanded(
                    child: Slider(
                      value: _shift.toDouble(),
                      min: 1,
                      max: 25,
                      divisions: 24,
                      label: '$_shift',
                      onChanged: (v) => setState(() => _shift = v.round()),
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 16),
            _buildOutput(output),

            // シーザーの総当たり補助
            if (_method == CipherMethod.caesar) ...[
              const SizedBox(height: 24),
              const Text('総当たり（解読補助）',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildBruteForce(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildOutput(String output) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.indigo.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.indigo),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('結果', style: TextStyle(fontWeight: FontWeight.bold)),
              // コピー用ボタン
              IconButton(
                icon: const Icon(Icons.copy, size: 18),
                tooltip: 'コピー',
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: output));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('結果をコピーしました')),
                  );
                },
              ),
            ],
          ),
          SelectableText(
            output.isEmpty ? '(空)' : output,
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }

  // シーザー1〜25の結果を一覧表示
  Widget _buildBruteForce() {
    final all = bruteForceCaesar(_input.text);
    return Column(
      children: [
        for (int s = 1; s < 26; s++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 40,
                  child: Text('+$s',
                      style: const TextStyle(
                          color: Colors.indigo, fontWeight: FontWeight.bold)),
                ),
                Expanded(child: SelectableText(all[s] ?? '')),
              ],
            ),
          ),
      ],
    );
  }
}

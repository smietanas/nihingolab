import 'package:flutter/material.dart';

import '../../data/topic_lessons.dart';
import '../general/lesson_layout.dart';

class NarimasuScreen extends StatelessWidget {
  const NarimasuScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);
  static const Color _purple = Color(0xFF7B1FA2);
  static const Color _green = Color(0xFF2E7D32);
  static const Color _orange = Color(0xFFEF6C00);

  @override
  Widget build(BuildContext context) {
    return LessonLayout(
      lesson: narimasuTopicLesson,
      lessonId: 'narimasu',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _card(
              color: _accent,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '～なります',
                    style: TextStyle(
                      color: _accent,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Konstrukcja opisuje zmianę stanu, cechy lub sytuacji '
                    '– informuje, że coś staje się jakieś.',
                    style: TextStyle(
                      color: _text.withValues(alpha: 0.8),
                      fontSize: 13.5,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'stawać się…, robić się…',
                    style: TextStyle(
                      color: _text.withValues(alpha: 0.8),
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _card(
              color: _purple,
              child: _pattern(
                title: 'い-przymiotniki',
                color: _purple,
                parts: [
                  const _Part('さむい', _purple),
                  const _Part(' → ', _text),
                  const _Part('さむい', _purple, strikeSuffix: 'い'),
                  const _Part(' + ', _text),
                  const _Part('く なります', _green),
                  const _Part(' → ', _text),
                  const _Part('さむく なります', _green),
                ],
                note: 'staje się zimno / robi się zimno',
              ),
            ),
            const SizedBox(height: 14),
            _card(
              color: _orange,
              child: _pattern(
                title: 'な-przymiotniki',
                color: _orange,
                parts: [
                  _Part('ひまな', _orange),
                  _Part(' + に なります ', _text),
                  _Part('ひまに なります', _green),
                ],
                note: 'robi się więcej wolnego czasu',
              ),
            ),
            const SizedBox(height: 14),
            _card(
              color: _green,
              child: _pattern(
                title: 'rzeczowniki',
                color: _green,
                parts: [
                  _Part('にじゅうごさい', _accent),
                  _Part(' + に なります ', _text),
                  _Part('にじゅうごさいに なります', _green),
                ],
                note: 'staje się 25-latkiem',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pattern({
    required String title,
    required Color color,
    required List<_Part> parts,
    required String note,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 5,
              height: 22,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                color: color,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (final part in parts)
              Text.rich(
                TextSpan(
                  style: TextStyle(
                    color: part.color,
                    fontSize: 20,
                    fontWeight: part.color == _text
                        ? FontWeight.w500
                        : FontWeight.w700,
                  ),
                  children: _spans(part),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          note,
          style: TextStyle(color: _text.withValues(alpha: 0.8), fontSize: 13),
        ),
      ],
    );
  }

  List<TextSpan> _spans(_Part part) {
    final suffix = part.strikeSuffix;
    if (suffix == null || suffix.isEmpty || !part.text.endsWith(suffix)) {
      return [TextSpan(text: part.text)];
    }

    final head = part.text.substring(0, part.text.length - suffix.length);
    return [
      TextSpan(text: head),
      TextSpan(
        text: suffix,
        style: const TextStyle(
          decoration: TextDecoration.lineThrough,
          decorationThickness: 2,
        ),
      ),
    ];
  }

  Widget _card({required Color color, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _Part {
  const _Part(this.text, this.color, {this.strikeSuffix});

  final String text;
  final Color color;
  final String? strikeSuffix;
}

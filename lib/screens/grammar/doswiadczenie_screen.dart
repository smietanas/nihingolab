import 'package:flutter/material.dart';

import '../../data/topic_lessons.dart';
import '../general/lesson_layout.dart';

class DoswiadczenieScreen extends StatelessWidget {
  const DoswiadczenieScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _green = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return LessonLayout(
      lesson: doswiadczenieTopicLesson,
      lessonId: 'doswiadczenie',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Doświadczenie',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _card(
              children: [
                const Text(
                  '～た ことが あります',
                  style: TextStyle(
                    color: _accent,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Używamy, aby opowiedzieć o doświadczeniach '
                  'z przeszłości.',
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.8),
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'た to czasownik w formie prostej – dlatego w tej '
                  'konstrukcji używamy formy prostej zakończonej na た.',
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.65),
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: const [
                    _Chip('czasownik', 'forma prosta (た)', Color(0xFF5C6BC0)),
                    _Chip('', 'こと', Color(0xFF00897B)),
                    _Chip('', 'が', Color(0xFF546E7A)),
                    _Chip('', 'あります', Color(0xFFEF6C00)),
                  ],
                ),
                const SizedBox(height: 14),
                _conjugationRow('たべる', 'たべた'),
                _conjugationRow('のむ', 'のんだ'),
                _conjugationRow('する', 'した'),
                _conjugationRow('くる', 'きた'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _conjugationRow(String from, String to) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text.rich(
        TextSpan(
          style: const TextStyle(fontSize: 15, color: _text),
          children: [
            TextSpan(text: from),
            TextSpan(
              text: '  →  ',
              style: TextStyle(color: _text.withValues(alpha: 0.45)),
            ),
            TextSpan(
              text: to,
              style: const TextStyle(
                color: _green,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextSpan(
              text: '  + ことが あります',
              style: TextStyle(color: _text.withValues(alpha: 0.75)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.top, this.bottom, this.color);

  final String top;
  final String bottom;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (top.isNotEmpty)
            Text(
              top,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          Text(
            bottom,
            style: TextStyle(
              color: color,
              fontSize: top.isEmpty ? 13 : 10.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

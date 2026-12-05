import 'package:flutter/material.dart';

import '../../data/topic_lessons.dart';
import '../general/lesson_layout.dart';

class TatariScreen extends StatelessWidget {
  const TatariScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _green = Color(0xFF2E7D32);
  static const Color _blue = Color(0xFF1E88E5);

  @override
  Widget build(BuildContext context) {
    return LessonLayout(
      lesson: tatariTopicLesson,
      lessonId: 'tatari',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Wiele czynności',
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
                  '〜たり、〜たり する',
                  style: TextStyle(
                    color: _accent,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Wymienianie czynności „między innymi”.',
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.8),
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                _note('〜た – forma prosta czasu przeszłego (twierdzenie)'),
                const SizedBox(height: 8),
                _conjugationRow('のむ', 'のんで', 'のんだ'),
                _conjugationRow('いく', 'いって', 'いった'),
              ],
            ),
            const SizedBox(height: 14),
            _card(
              children: [
                const Text(
                  'Jak tworzyć 〜たり',
                  style: TextStyle(
                    color: _accent,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                _buildRow('たべる', 'たべた', 'たべたり'),
                _buildRow('のむ', 'のんだ', 'のんだり'),
                const SizedBox(height: 10),
                Text(
                  'する na końcu może się odmieniać na wszystkie inne '
                  'formy w zależności od potrzeby i kontekstu.',
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.8),
                    fontSize: 13,
                    height: 1.45,
                  ),
                ),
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

  Widget _note(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: _blue,
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _conjugationRow(String from, String middle, String to) {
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
            TextSpan(text: middle),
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
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String from, String taForm, String tarForm) {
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
            TextSpan(text: taForm),
            TextSpan(
              text: '  + り → ',
              style: TextStyle(color: _text.withValues(alpha: 0.6)),
            ),
            TextSpan(
              text: tarForm,
              style: const TextStyle(
                color: _green,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

}

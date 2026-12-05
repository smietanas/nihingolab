import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../models/lesson.dart';
import '../general/lesson_layout.dart';

class GivingReceivingScreen extends StatelessWidget {
  const GivingReceivingScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: 'Dawanie, otrzymywanie, pożyczanie i uczenie',
      description: '',
      sections: const [],
      examples: const [],
      questions: const [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'dawanieOtrzymywanie',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Dawanie i otrzymywanie',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _card(
              title: 'に – dawać / pożyczyć / nauczyć',
              color: const Color(0xFF5C6BC0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Zawsze podajemy osobę, której coś dajemy lub od której '
                    'coś otrzymujemy — z partykułą に.',
                    style: TextStyle(
                      color: _text.withValues(alpha: 0.8),
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const _VerbRow('あげます', 'agemasu', 'dać'),
                  const _VerbRow('かします', 'kashimasu', 'pożyczyć'),
                  const _VerbRow('おしえます', 'oshiemasu', 'nauczyć'),
                  const _VerbRow('でんわを かけます', 'denwa o kakemasu', 'zadzwonić'),
                  const SizedBox(height: 10),
                ],
              ),
            ),
            _card(
              title: 'に – otrzymywać / pożyczyć od kogoś / nauczyć się',
              color: const Color(0xFF00897B),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Te czasowniki oznaczają, że coś się od kogoś dostaje. '
                    'Osobę, od której otrzymujemy, oznaczamy に.',
                    style: TextStyle(
                      color: _text.withValues(alpha: 0.8),
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const _VerbRow('もらいます', 'moraimasu', 'otrzymać'),
                  const _VerbRow('かります', 'karimasu', 'pożyczyć od kogoś'),
                  const _VerbRow(
                    'ならいます',
                    'naraimasu',
                    'nauczyć się od kogoś',
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
            _card(
              title: 'から jako zamiennik に',
              color: const Color(0xFFEF6C00),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Zamiast に można użyć から. Gdy coś otrzymujemy od '
                    'organizacji, zawsze używamy から.',
                    style: TextStyle(
                      color: _text.withValues(alpha: 0.8),
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({
    required String title,
    required Color color,
    required Widget child,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: Row(
              children: [
                Container(
                  width: 5,
                  height: 30,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: _accent,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(height: 1, color: color.withValues(alpha: 0.15)),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            child: child,
          ),
        ],
      ),
    );
  }
}

class _VerbRow extends StatelessWidget {
  const _VerbRow(this.japanese, this.romaji, this.polish);

  final String japanese;
  final String romaji;
  final String polish;

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 120),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: _accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: _accent.withValues(alpha: 0.35)),
            ),
            child: Text(
              japanese,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: _accent,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              AppSettings.instance.showRomaji
                  ? '$romaji – $polish'
                  : polish,
              style: const TextStyle(color: _text, fontSize: 13.5),
            ),
          ),
        ],
      ),
    );
  }
}

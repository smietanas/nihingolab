import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../models/lesson.dart';
import '../general/lesson_layout.dart';

class KaraMadeScreen extends StatelessWidget {
  const KaraMadeScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  static const List<_Usage> _usages = [
    _Usage('godziny', 'しちじ から じゅうじ まで', 'od 7 do 10'),
    _Usage('miejsca', 'おおさか から しぶや まで', 'z Osaki do Shibuyi'),
    _Usage('ilość', 'じゅう ページ から にじゅう ページ まで', 'od 10 do 20'),
  ];

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: 'Od… do… – から / まで',
      description: '',
      sections: const [],
      examples: const [],
      questions: const [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'karaMade',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'から / まで – od… do…',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _card(
              title: 'から・まで',
              color: const Color(0xFF5C6BC0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      _Chip('から', 'kara', 'od', Color(0xFF5C6BC0)),
                      SizedBox(width: 8),
                      _Chip('まで', 'made', 'do', Color(0xFF00897B)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  for (var index = 0; index < _usages.length; index++)
                    _usageRow(_usages[index], index.isEven),
                ],
              ),
            ),
            _card(
              title: 'Pytania o godziny',
              color: const Color(0xFF00897B),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'なんじ から なんじ まで ですか。 – od której do której?',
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

  Widget _usageRow(_Usage usage, bool shaded) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: shaded
            ? const Color(0xFF5C6BC0).withValues(alpha: 0.04)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 74),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF5C6BC0).withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xFF5C6BC0).withValues(alpha: 0.35),
              ),
            ),
            child: Text(
              usage.label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF5C6BC0),
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  usage.japanese,
                  style: const TextStyle(
                    color: _accent,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  usage.polish,
                  style: const TextStyle(color: _text, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.japanese, this.romaji, this.polish, this.color);

  final String japanese;
  final String romaji;
  final String polish;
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
          Text(
            japanese,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            AppSettings.instance.showRomaji
                ? '$romaji – $polish'
                : polish,
            style: TextStyle(
              color: color.withValues(alpha: 0.75),
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
class _Usage {
  const _Usage(this.label, this.japanese, this.polish);

  final String label;
  final String japanese;
  final String polish;
}
import 'package:flutter/material.dart';

import '../../models/lesson.dart';
import 'lesson_layout.dart';

class MonthsScreen extends StatelessWidget {
  const MonthsScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  static const List<_MonthRow> _months = [
    _MonthRow('いちがつ', 'ichigatsu', 'Styczeń', Color(0xFF5C6BC0)),
    _MonthRow('にがつ', 'nigatsu', 'Luty', Color(0xFF5C6BC0)),
    _MonthRow('さんがつ', 'sangatsu', 'Marzec', Color(0xFF5C6BC0)),
    _MonthRow('しがつ', 'shigatsu', 'Kwiecień', Color(0xFF5C6BC0)),
    _MonthRow('ごがつ', 'gogatsu', 'Maj', Color(0xFF5C6BC0)),
    _MonthRow('ろくがつ', 'rokugatsu', 'Czerwiec', Color(0xFF5C6BC0)),
    _MonthRow('しちがつ', 'shichigatsu', 'Lipiec', Color(0xFF5C6BC0)),
    _MonthRow('はちがつ', 'hachigatsu', 'Sierpień', Color(0xFF5C6BC0)),
    _MonthRow('くがつ', 'kugatsu', 'Wrzesień', Color(0xFF5C6BC0)),
    _MonthRow('じゅうがつ', 'juugatsu', 'Październik', Color(0xFF5C6BC0)),
    _MonthRow('じゅういちがつ', 'juuichigatsu', 'Listopad', Color(0xFF5C6BC0)),
    _MonthRow('じゅうにがつ', 'juunigatsu', 'Grudzień', Color(0xFF5C6BC0)),
  ];

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: 'Miesiące',
      description: '',
      sections: const [],
      examples: const [],
      questions: const [
        LessonQuestion(prompt: 'Styczeń', answer: 'いちがつ'),
        LessonQuestion(prompt: 'Luty', answer: 'にがつ'),
        LessonQuestion(prompt: 'Marzec', answer: 'さんがつ'),
        LessonQuestion(prompt: 'Kwiecień', answer: 'しがつ'),
        LessonQuestion(prompt: 'Maj', answer: 'ごがつ'),
        LessonQuestion(prompt: 'Czerwiec', answer: 'ろくがつ'),
        LessonQuestion(prompt: 'Lipiec', answer: 'しちがつ'),
        LessonQuestion(prompt: 'Sierpień', answer: 'はちがつ'),
        LessonQuestion(prompt: 'Wrzesień', answer: 'くがつ'),
        LessonQuestion(prompt: 'Październik', answer: 'じゅうがつ'),
        LessonQuestion(prompt: 'Listopad', answer: 'じゅういちがつ'),
        LessonQuestion(prompt: 'Grudzień', answer: 'じゅうにがつ'),
      ],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'months',
      manualQuestionsOnly: true,
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Miesiące',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Liczba + がつ (gatsu). Uwaga na wyjątki: 4月 しがつ, '
              '7月 しちがつ, 9月 くがつ.',
              style: TextStyle(
                color: _text.withValues(alpha: 0.8),
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0xFFE6CFA8)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.brown.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  for (var index = 0; index < _months.length; index++)
                    _monthRow(_months[index], index.isEven),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _monthRow(_MonthRow month, bool shaded) {
    const exceptionReadings = {'しがつ', 'しちがつ', 'くがつ'};
    final isException = exceptionReadings.contains(month.reading);
    final rowColor = isException ? const Color(0xFF00796B) : month.color;

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: isException
            ? rowColor.withValues(alpha: 0.08)
            : shaded
            ? month.color.withValues(alpha: 0.05)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: rowColor.withValues(alpha: isException ? 0.4 : 0.25),
        ),
      ),
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 110),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: rowColor.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(
                color: rowColor.withValues(alpha: isException ? 0.55 : 0.4),
              ),
            ),
            child: Text(
              month.reading,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: rowColor,
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              month.romaji,
              style: TextStyle(
                color: _text.withValues(alpha: 0.65),
                fontSize: 12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                month.polish,
                style: TextStyle(
                  color: rowColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (isException)
                const Text(
                  'wyjątek',
                  style: TextStyle(
                    color: Color(0xFF00796B),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
class _MonthRow {
  const _MonthRow(this.reading, this.romaji, this.polish, this.color);

  final String reading;
  final String romaji;
  final String polish;
  final Color color;
}

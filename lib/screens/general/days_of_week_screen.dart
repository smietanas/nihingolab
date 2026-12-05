import 'package:flutter/material.dart';

import '../../models/lesson.dart';
import 'lesson_layout.dart';

class DaysOfWeekScreen extends StatelessWidget {
  const DaysOfWeekScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  static const List<_DayRow> _days = [
    _DayRow('月曜日', 'げつようび', 'getsuyoubi', 'Poniedziałek', Color(0xFF5C6BC0)),
    _DayRow('火曜日', 'かようび', 'kayoubi', 'Wtorek', Color(0xFFE64A19)),
    _DayRow('水曜日', 'すいようび', 'suiyoubi', 'Środa', Color(0xFF1E88E5)),
    _DayRow('木曜日', 'もくようび', 'mokuyoubi', 'Czwartek', Color(0xFF2E7D32)),
    _DayRow('金曜日', 'きんようび', 'kinyoubi', 'Piątek', Color(0xFFF9A825)),
    _DayRow('土曜日', 'どようび', 'doyoubi', 'Sobota', Color(0xFF00838F)),
    _DayRow('日曜日', 'にちようび', 'nichiyoubi', 'Niedziela', Color(0xFFC62828)),
  ];

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: 'Dni tygodnia',
      description: '',
      sections: const [],
      examples: const [],
      questions: const [
        LessonQuestion(prompt: 'Poniedziałek', answer: 'げつようび'),
        LessonQuestion(prompt: 'Wtorek', answer: 'かようび'),
        LessonQuestion(prompt: 'Środa', answer: 'すいようび'),
        LessonQuestion(prompt: 'Czwartek', answer: 'もくようび'),
        LessonQuestion(prompt: 'Piątek', answer: 'きんようび'),
        LessonQuestion(prompt: 'Sobota', answer: 'どようび'),
        LessonQuestion(prompt: 'Niedziela', answer: 'にちようび'),
      ],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'days',
      manualQuestionsOnly: true,
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Dni tygodnia',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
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
                  for (var index = 0; index < _days.length; index++)
                    _dayRow(_days[index], index.isEven),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dayRow(_DayRow day, bool shaded) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: shaded
            ? day.color.withValues(alpha: 0.05)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: day.color.withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 84),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: day.color.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: day.color.withValues(alpha: 0.4)),
            ),
            child: Text(
              day.japanese,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: day.color,
                fontSize: 15,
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
                  day.reading,
                  style: const TextStyle(
                    color: _text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
                Text(
                  day.romaji,
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.6),
                    fontSize: 11.5,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          Text(
            day.polish,
            style: TextStyle(
              color: day.color,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _DayRow {
  const _DayRow(
    this.japanese,
    this.reading,
    this.romaji,
    this.polish,
    this.color,
  );

  final String japanese;
  final String reading;
  final String romaji;
  final String polish;
  final Color color;
}

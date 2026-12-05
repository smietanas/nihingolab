import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../data/question_words_lesson.dart';
import '../../models/lesson.dart';
import 'lesson_layout.dart';

class _QuestionText extends StatelessWidget {
  const _QuestionText({required this.text, required this.style});

  final String text;
  final TextStyle style;

  static final RegExp _pattern = RegExp(r'(なんで|なん|なに|何)');
  static const Color _nanColor = Color(0xFF8E24AA);
  static const Color _naniColor = Color(0xFF00897B);
  static const Color _nandeColor = Color(0xFFEF6C00);

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    var lastIndex = 0;

    for (final match in _pattern.allMatches(text)) {
      if (match.start > lastIndex) {
        spans.add(TextSpan(text: text.substring(lastIndex, match.start)));
      }
      final word = match.group(0)!;
      spans.add(
        TextSpan(
          text: word,
          style: TextStyle(
            color: _colorFor(word),
            fontWeight: FontWeight.w800,
          ),
        ),
      );
      lastIndex = match.end;
    }

    if (lastIndex < text.length) {
      spans.add(TextSpan(text: text.substring(lastIndex)));
    }

    return Text.rich(TextSpan(style: style, children: spans));
  }

  Color _colorFor(String word) {
    if (word == 'なんで') return _nandeColor;
    if (word == 'なに') return _naniColor;
    return _nanColor;
  }
}

class QuestionWordsScreen extends StatelessWidget {
  const QuestionWordsScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  static const List<Color> _palette = [
    Color(0xFF00897B),
    Color(0xFF5C6BC0),
    Color(0xFFEF6C00),
    Color(0xFF8E24AA),
    Color(0xFF2E7D32),
    Color(0xFF00838F),
    Color(0xFFC62828),
  ];

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: 'Pytania – spis',
      description: '',
      sections: const [],
      examples: const [],
      questions: const [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'pytania',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Pytania – spis',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            for (var index = 0;
                index < questionWordSections.length;
                index++) ...[
              _sectionCard(
                questionWordSections[index],
                _palette[index % _palette.length],
              ),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }

  Widget _sectionCard(QuestionWordSection section, Color color) {
    return Container(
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
                    section.title,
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
          if (section.description != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: _QuestionText(
                text: section.description!,
                style: TextStyle(
                  color: _text.withValues(alpha: 0.8),
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ),
          Container(height: 1, color: color.withValues(alpha: 0.15)),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
            child: Column(
              children: [
                for (var index = 0; index < section.rows.length; index++)
                  _row(section.rows[index], color, index.isEven),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(QuestionWordRow row, Color color, bool shaded) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      decoration: BoxDecoration(
        color: shaded ? color.withValues(alpha: 0.05) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 96),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              row.japanese,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (AppSettings.instance.showRomaji)
                  Text(
                    row.romaji,
                    style: const TextStyle(
                      color: _text,
                      fontSize: 14,
                      height: 1.35,
                    ),
                  ),
                if (row.note != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    row.note!,
                    style: TextStyle(
                      color: _text.withValues(alpha: 0.6),
                      fontSize: 11.5,
                      height: 1.3,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

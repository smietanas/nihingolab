import 'package:flutter/material.dart';

import '../../models/lesson.dart';
import 'lesson_layout.dart';

const Color _accent = Color(0xFF8C5A2B);
const Color _text = Color(0xFF5C4632);
const Color _imasuColor = Color(0xFF2E7D32);
const Color _arimasuColor = Color(0xFF5C6BC0);

class ImasuArimasuScreen extends StatelessWidget {
  const ImasuArimasuScreen({super.key});

  static const List<Color> _palette = [
    Color(0xFF2E7D32),
    Color(0xFF00897B),
    Color(0xFF5C6BC0),
    Color(0xFFEF6C00),
  ];

  static const List<_InfoSection> _sections = [
    _InfoSection(
      title: 'あります – rzeczy i rośliny',
      description: 'あります używamy dla przedmiotów, rzeczy, miejsc i roślin.',
      formula: ['N', 'が', 'あります'],
    ),
    _InfoSection(
      title: 'Miejsce, w którym coś się znajduje',
      description: 'Tak opisujemy miejsce znajdywania się przedmiotu.',
      formula: ['Miejsce', 'に', 'N', 'が', 'あります'],
    ),
    _InfoSection(
      title: 'います – ludzie i zwierzęta',
      description: 'います używamy, gdy mówimy o żywych istotach.',
      formula: ['N', 'が', 'います'],
    ),
    _InfoSection(
      title: 'Miejsce osoby lub zwierzęcia',
      description: 'Tak opisujemy miejsce przebywania osoby lub zwierzęcia.',
      formula: ['Miejsce', 'に', 'N', 'が', 'います'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const lesson = Lesson(
      title: 'います / あります',
      description: '',
      sections: [],
      examples: [],
      questions: [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'imasuArimasu',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _HighlightText(
              text: 'います / あります',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Żywe / Nieżywe',
              style: TextStyle(
                color: _text,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            for (var index = 0; index < _sections.length; index++) ...[
              _sectionCard(
                _sections[index],
                _palette[index % _palette.length],
              ),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }

  Widget _sectionCard(_InfoSection section, Color color) {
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
                  child: _HighlightText(
                    text: section.title,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              section.description,
              style: TextStyle(
                color: _text.withValues(alpha: 0.8),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Wrap(
              spacing: 6,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (var index = 0; index < section.formula.length; index++) ...[
                  if (index > 0) const _Plus(),
                  _formulaChip(section.formula[index], color),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _formulaChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _HighlightText extends StatelessWidget {
  const _HighlightText({required this.text, required this.style});

  final String text;
  final TextStyle style;

  static final RegExp _pattern = RegExp(r'(います|あります)');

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
            color: word == 'います' ? _imasuColor : _arimasuColor,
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
}

class _Plus extends StatelessWidget {
  const _Plus();

  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.add_rounded, size: 15, color: Color(0xFFB9A38F));
  }
}

class _InfoSection {
  const _InfoSection({
    required this.title,
    required this.description,
    required this.formula,
  });

  final String title;
  final String description;
  final List<String> formula;
}

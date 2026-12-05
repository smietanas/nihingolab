import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../models/lesson.dart';
import 'lesson_layout.dart';

class DemonstrativesScreen extends StatelessWidget {
  const DemonstrativesScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  static const List<Color> _palette = [
    Color(0xFF5C6BC0),
    Color(0xFF00897B),
    Color(0xFFEF6C00),
  ];

  static const List<DemonstrativeSection> _sections = [
    DemonstrativeSection(
      title: 'これ・それ・あれ',
      description: 'Zaimki wskazujące: to, tamto.',
      rows: [
        DemonstrativeRow(
          japanese: 'これ',
          romaji: '（これ）',
          note: 'to – blisko mówiącego',
        ),
        DemonstrativeRow(
          japanese: 'それ',
          romaji: '（それ）',
          note: 'to – blisko słuchającego',
        ),
        DemonstrativeRow(
          japanese: 'あれ',
          romaji: '（あれ）',
          note: 'tamto – daleko od obu',
        ),
      ],
    ),
    DemonstrativeSection(
      title: 'この・その・あの',
      description: 'Stoją przed rzeczownikiem: ten / ta / tamten.',
      rows: [
        DemonstrativeRow(
          japanese: 'この',
          romaji: '（この）',
          note: 'ten, ta – np. この くるま (ten samochód)',
        ),
        DemonstrativeRow(
          japanese: 'その',
          romaji: '（その）',
          note: 'ten, ta – np. その ほん (ta książka)',
        ),
        DemonstrativeRow(
          japanese: 'あの',
          romaji: '（あの）',
          note: 'tamten, tamta – np. あの ひと (tamta osoba)',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: 'Kore / Sore / Are',
      description: '',
      sections: const [],
      examples: const [],
      questions: const [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'demonstratives',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Kore / Sore / Are',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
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

  Widget _sectionCard(DemonstrativeSection section, Color color) {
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
              child: Text(
                section.description!,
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

  Widget _row(DemonstrativeRow row, Color color, bool shaded) {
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
            constraints: const BoxConstraints(minWidth: 110),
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

class DemonstrativeRow {
  const DemonstrativeRow({
    required this.japanese,
    required this.romaji,
    this.note,
  });

  final String japanese;
  final String romaji;
  final String? note;
}

class DemonstrativeSection {
  const DemonstrativeSection({
    required this.title,
    this.description,
    required this.rows,
  });

  final String title;
  final String? description;
  final List<DemonstrativeRow> rows;
}

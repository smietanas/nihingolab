import 'package:flutter/material.dart';

import '../../models/lesson.dart';
import '../general/lesson_layout.dart';

class NaiScreen extends StatelessWidget {
  const NaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _NaiLesson(
      title: 'Forma przecząca – ～ない',
      lessonId: 'nai',
      summary: 'Forma przecząca czasowników mówi, że czynność nie jest '
          'wykonywana. Tworzymy ją od formy słownikowej i końcówki ない.',
      sections: [
        _Section(
          title: 'Czasowniki I-stopniowe',
          color: Color(0xFF5C6BC0),
          description: 'Odcinamy る i dodajemy ない.',
          patterns: [
            _Pattern([
              _Part('たべる', '→ たべ', Color(0xFF5C6BC0)),
              _Part('ない', 'たべない', Color(0xFF00897B)),
            ]),
          ],
        ),
        _Section(
          title: 'Czasowniki V-stopniowe',
          color: Color(0xFFEF6C00),
          description: 'Baza あ → ない. Uwaga: かう → かわない (う → わ).',
          patterns: [
            _Pattern([
              _Part('よむ', '→ よまない', Color(0xFFEF6C00)),
              _Part('かく', '→ かかない', Color(0xFFEF6C00)),
            ]),
            _Pattern([
              _Part('およぐ', '→ およがない', Color(0xFFEF6C00)),
              _Part('かう', '→ かわない', Color(0xFFEF6C00)),
            ]),
          ],
        ),
        _Section(
          title: 'Czasowniki nieregularne',
          color: Color(0xFF8E24AA),
          description: 'Formy specjalne do zapamiętania.',
          patterns: [
            _Pattern([
              _Part('する', '→ しない', Color(0xFF8E24AA)),
              _Part('くる', '→ こない', Color(0xFF8E24AA)),
            ]),
          ],
        ),
      ],
    );
  }
}

class NakerebaScreen extends StatelessWidget {
  const NakerebaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _NaiLesson(
      title: 'Musieć – ～なければなりません',
      lessonId: 'nakereba',
      summary: '～なければなりません oznacza obowiązek – „muszę”, „trzeba”. '
          'Powstaje z formy przeczącej ない z końcówką ければ i なりません.',
      sections: [
        _Section(
          title: '～なければなりません',
          color: Color(0xFFC62828),
          description: 'Trzeba, musieć. Rdzeń czasownika + なければなりません.',
          patterns: [
            _Pattern([
              _Part('たべ', 'rdzeń', Color(0xFF5C6BC0)),
              _Part('なければなりません', 'muszę zjeść', Color(0xFFC62828)),
            ]),
            _Pattern([
              _Part('し', 'rdzeń suru', Color(0xFF8E24AA)),
              _Part('なければなりません', 'muszę zrobić', Color(0xFFC62828)),
            ]),
          ],
        ),
      ],
    );
  }
}

class NakutemoScreen extends StatelessWidget {
  const NakutemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _NaiLesson(
      title: 'Nie trzeba – ～なくてもいいです',
      lessonId: 'nakutemo',
      sections: [
        _Section(
          title: '～なくてもいいです',
          color: Color(0xFF2E7D32),
          description: 'Nie trzeba, nie musisz. Rdzeń + なくてもいいです.',
          patterns: [
            _Pattern([
              _Part('たべ', 'rdzeń', Color(0xFF5C6BC0)),
              _Part('なくてもいいです', 'nie muszę', Color(0xFF2E7D32)),
            ]),
            _Pattern([
              _Part('こ', 'rdzeń kuru', Color(0xFF8E24AA)),
              _Part('なくてもいいです', 'nie muszę przyjść', Color(0xFF2E7D32)),
            ]),
          ],
        ),
      ],
    );
  }
}

class _NaiLesson extends StatelessWidget {
  const _NaiLesson({
    required this.title,
    required this.lessonId,
    required this.sections,
    this.summary,
  });

  final String title;
  final String lessonId;
  final List<_Section> sections;
  final String? summary;

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: title,
      description: '',
      sections: const [],
      examples: const [],
      questions: const [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: lessonId,
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            if (summary != null) ...[
              Text(
                summary!,
                style: TextStyle(
                  color: _text.withValues(alpha: 0.8),
                  fontSize: 13.5,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
            ],
            for (final section in sections) ...[
              _card(section),
              const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }

  Widget _card(_Section section) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: section.color.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: section.color.withValues(alpha: 0.12),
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
                    color: section.color,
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
          Container(height: 1, color: section.color.withValues(alpha: 0.15)),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  section.description,
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.8),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                for (final pattern in section.patterns)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (
                            var partIndex = 0;
                            partIndex < pattern.parts.length;
                            partIndex++
                          ) ...[
                            if (partIndex > 0) const SizedBox(width: 6),
                            _chip(pattern.parts[partIndex]),
                          ],
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(_Part part) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: part.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: part.color.withValues(alpha: 0.35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            part.text,
            style: TextStyle(
              color: part.color,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (part.note != null)
            Text(
              part.note!,
              style: TextStyle(
                color: part.color.withValues(alpha: 0.75),
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}

class _Part {
  const _Part(this.text, this.note, this.color);

  final String text;
  final String? note;
  final Color color;
}

class _Pattern {
  const _Pattern(this.parts);

  final List<_Part> parts;
}

class _Section {
  const _Section({
    required this.title,
    required this.color,
    required this.description,
    required this.patterns,
  });

  final String title;
  final Color color;
  final String description;
  final List<_Pattern> patterns;
}

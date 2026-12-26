import 'package:flutter/material.dart';

import '../../models/lesson.dart';
import '../general/lesson_layout.dart';

class MaeNiScreen extends StatelessWidget {
  const MaeNiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TimeScreen(
      title: '～まえに – przed',
      lessonId: 'maeni',
      sections: [
        _Section(
          title: 'Rzeczownik + の + まえに',
          color: Color(0xFF5C6BC0),
          description: 'Przed zrobieniem czegoś (rzeczownik).',
          patterns: [
            _Pattern([
              _Part('rzeczownik', null, Color(0xFF5C6BC0)),
              _Part('の', null, Color(0xFF546E7A)),
              _Part('まえに', 'przed', Color(0xFF00897B)),
            ]),
          ],
        ),
        _Section(
          title: 'Czasownik + まえに',
          color: Color(0xFFEF6C00),
          description:
              'Czasownik w formie słownikowej + まえに, '
              'czyli „zanim coś zrobimy”.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'forma słownikowa', Color(0xFF5C6BC0)),
              _Part('まえに', 'zanim', Color(0xFFEF6C00)),
            ]),
          ],
        ),
      ],
    );
  }
}

class TokiScreen extends StatelessWidget {
  const TokiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TimeScreen(
      title: '～とき – kiedy',
      lessonId: 'toki',
      description:
          'Używamy do określania momentu lub okresu, '
          'w którym coś się dzieje, działo lub wydarzy.',
      sections: [
        _Section(
          title: 'N の とき / czasownik + とき',
          color: Color(0xFF00897B),
          description:
              '〜とき oznacza „kiedy…”. Z rzeczownikiem '
              'używamy の: こどものとき (kiedy byłem dzieckiem).',
          patterns: [
            _Pattern([
              _Part('rzeczownik / czasownik', null, Color(0xFF5C6BC0)),
              _Part('の', 'opcjonalnie', Color(0xFF546E7A)),
              _Part('とき', 'kiedy', Color(0xFF00897B)),
            ]),
          ],
        ),
      ],
    );
  }
}

class KataScreen extends StatelessWidget {
  const KataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TimeScreen(
      title: 'Sposób robienia – ～かた',
      lessonId: 'kata',
      sections: [
        _Section(
          title: '〜かた – sposób robienia',
          color: Color(0xFF8E24AA),
          description:
              'Bierzemy czasownik w formie ます i odcinamy ます. '
              'Obiekt + の + czasownik + かた.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'bez ます', Color(0xFF5C6BC0)),
              _Part('かた', 'sposób', Color(0xFF8E24AA)),
            ]),
            _Pattern([
              _Part('obiekt', null, Color(0xFFEF6C00)),
              _Part('の', null, Color(0xFF546E7A)),
              _Part('czasownik', 'bez ます', Color(0xFF5C6BC0)),
              _Part('かた', 'sposób', Color(0xFF8E24AA)),
            ]),
          ],
        ),
      ],
    );
  }
}

class _TimeScreen extends StatelessWidget {
  const _TimeScreen({
    required this.title,
    required this.lessonId,
    required this.sections,
    this.description,
  });

  final String title;
  final String lessonId;
  final List<_Section> sections;
  final String? description;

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
            if (description != null) ...[
              Text(
                description!,
                style: const TextStyle(
                  color: _text,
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
                for (
                  var patternIndex = 0;
                  patternIndex < section.patterns.length;
                  patternIndex++
                ) ...[
                  if (patternIndex > 0)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Divider(
                        thickness: 1,
                        color: section.color.withValues(alpha: 0.25),
                      ),
                    ),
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
                            partIndex <
                                section.patterns[patternIndex].parts.length;
                            partIndex++
                          ) ...[
                            if (partIndex > 0) const SizedBox(width: 6),
                            _chip(
                              section.patterns[patternIndex].parts[partIndex],
                            ),
                          ],
                        ],
                      ),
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

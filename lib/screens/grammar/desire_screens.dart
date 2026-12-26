import 'package:flutter/material.dart';

import '../../models/lesson.dart';
import '../general/lesson_layout.dart';

class TaiScreen extends StatelessWidget {
  const TaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DesireScreen(
      title: 'Chęć robienia/posiadania',
      lessonId: 'tai',
      sections: [
        _Section(
          title: 'Chęć robienia czegoś – ～たい / ～たくない',
          color: Color(0xFF5C6BC0),
          description:
              'Czasownik w temacie + たいです (chcę) / '
              'たくないです (nie chcę).',
          patterns: [
            _Pattern([
              _Part('czasownik', 'temat', Color(0xFF5C6BC0)),
              _Part('+', null, Color(0xFF546E7A)),
              _Part('たいです', 'chcę', Color(0xFF00897B)),
            ]),
            _Pattern([
              _Part('czasownik', 'temat', Color(0xFF5C6BC0)),
              _Part('+', null, Color(0xFF546E7A)),
              _Part('たくないです', 'nie chcę', Color(0xFFEF6C00)),
            ]),
          ],
        ),
        _Section(
          title: 'Chęć posiadania czegoś – ～が ほしいです',
          color: Color(0xFF00897B),
          description:
              'Rzeczownik + が + ほしいです (chcę mieć) / '
              'ほしくないです (nie chcę mieć).',
          patterns: [
            _Pattern([
              _Part('rzeczownik', null, Color(0xFF5C6BC0)),
              _Part('が', null, Color(0xFF546E7A)),
              _Part('ほしいです', 'chcę', Color(0xFF00897B)),
            ]),
            _Pattern([
              _Part('rzeczownik', null, Color(0xFF5C6BC0)),
              _Part('が', null, Color(0xFF546E7A)),
              _Part('ほしくないです', 'nie chcę', Color(0xFFEF6C00)),
            ]),
          ],
        ),
      ],
    );
  }
}

class HoshiScreen extends StatelessWidget {
  const HoshiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DesireScreen(
      title: 'Chęć posiadania – ほしい',
      lessonId: 'hoshi',
      sections: [
        _Section(
          title: '～が ほしいです',
          color: Color(0xFF00897B),
          description:
              'Rzeczownik + が + ほしいです (chcę mieć) / '
              'ほしくないです (nie chcę mieć).',
          patterns: [
            _Pattern([
              _Part('rzeczownik', null, Color(0xFF5C6BC0)),
              _Part('が', null, Color(0xFF546E7A)),
              _Part('ほしいです', 'chcę', Color(0xFF00897B)),
            ]),
            _Pattern([
              _Part('rzeczownik', null, Color(0xFF5C6BC0)),
              _Part('が', null, Color(0xFF546E7A)),
              _Part('ほしくないです', 'nie chcę', Color(0xFFEF6C00)),
            ]),
          ],
        ),
      ],
    );
  }
}

class MashouScreen extends StatelessWidget {
  const MashouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DesireScreen(
      title: 'Zachęta/propozycja',
      lessonId: 'mashou',
      sections: [
        _Section(
          title: '～ましょう – chodźmy!',
          color: Color(0xFFEF6C00),
          description:
              'Zamiast ます dodajemy ましょう. Wyraża zachętę '
              'lub wspólną propozycję.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'forma ます', Color(0xFF5C6BC0)),
              _Part('→', null, Color(0xFF546E7A)),
              _Part('ましょう', 'chodźmy', Color(0xFFEF6C00)),
            ]),
          ],
        ),
        _Section(
          title: '～ませんか – może…?',
          color: Color(0xFF8E24AA),
          description:
              'Przeczenie czasownika + か. Służy do propozycji '
              'lub zaproszenia.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'przeczenie', Color(0xFF5C6BC0)),
              _Part('+', null, Color(0xFF546E7A)),
              _Part('か', 'pytanie / propozycja', Color(0xFF8E24AA)),
            ]),
          ],
        ),
      ],
    );
  }
}

class MasenkaScreen extends StatelessWidget {
  const MasenkaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DesireScreen(
      title: 'Propozycja – ～ませんか',
      lessonId: 'masenka',
      sections: [
        _Section(
          title: '～ませんか – może…?',
          color: Color(0xFF8E24AA),
          description:
              'Przeczenie czasownika + か. Służy do propozycji '
              'lub zaproszenia.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'przeczenie', Color(0xFF5C6BC0)),
              _Part('+', null, Color(0xFF546E7A)),
              _Part('か', 'pytanie / propozycja', Color(0xFF8E24AA)),
            ]),
          ],
        ),
      ],
    );
  }
}

class _DesireScreen extends StatelessWidget {
  const _DesireScreen({
    required this.title,
    required this.lessonId,
    required this.sections,
  });

  final String title;
  final String lessonId;
  final List<_Section> sections;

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

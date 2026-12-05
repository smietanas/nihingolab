import 'package:flutter/material.dart';

import '../../models/lesson.dart';
import '../general/lesson_layout.dart';

class TeRenyuuScreen extends StatelessWidget {
  const TeRenyuuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TeScreen(
      title: 'Forma て – łączenie czynności',
      lessonId: 'teRenyuu',
      sections: [
        _Section(
          title: 'Czasownik て + kolejna czynność',
          color: Color(0xFF5C6BC0),
          description: 'Forma て łączy czynności w kolejności ich '
              'wykonywania: „i”, „a potem”, „następnie”. Nie trzeba '
              'powtarzać podmiotu. Ostatni czasownik określa czas '
              'całego zdania.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'forma て', Color(0xFF5C6BC0)),
              _Part('+', null, Color(0xFF546E7A)),
              _Part('kolejna czynność', null, Color(0xFF00897B)),
            ]),
          ],
        ),
      ],
    );
  }
}

class TeImasuScreen extends StatelessWidget {
  const TeImasuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TeScreen(
      title: 'Czynność ciągła – ～ています',
      lessonId: 'teImasu',
      sections: [
        _Section(
          title: '〜て form + います',
          color: Color(0xFF00897B),
          description: 'Opisuje czynność w chwili obecnej, trwający stan '
              'oraz nawyki. Czasownik w formie て + います.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'forma て', Color(0xFF5C6BC0)),
              _Part('+', null, Color(0xFF546E7A)),
              _Part('います / いません', null, Color(0xFF00897B)),
            ]),
          ],
        ),
      ],
    );
  }
}

class TeMoiScreen extends StatelessWidget {
  const TeMoiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TeScreen(
      title: 'Można – ～てもいいです',
      lessonId: 'teMoi',
      sections: [
        _Section(
          title: '～ても いいです – można',
          color: Color(0xFF2E7D32),
          description: 'Forma て + も いいです oznacza zgodę: „można”.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'forma て', Color(0xFF5C6BC0)),
              _Part('も', null, Color(0xFF546E7A)),
              _Part('いいです', 'można', Color(0xFF2E7D32)),
            ]),
          ],
        ),
      ],
    );
  }
}

class TeIkenaiScreen extends StatelessWidget {
  const TeIkenaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TeScreen(
      title: 'Nie można – ～てはいけません',
      lessonId: 'teIkenai',
      sections: [
        _Section(
          title: '～ては いけません – nie wolno',
          color: Color(0xFFC62828),
          description: 'Forma て + は いけません oznacza zakaz: '
              '„nie wolno / nie można”.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'forma て', Color(0xFF5C6BC0)),
              _Part('は', null, Color(0xFF546E7A)),
              _Part('いけません', 'nie wolno', Color(0xFFC62828)),
            ]),
          ],
        ),
      ],
    );
  }
}

class TeKudasaiScreen extends StatelessWidget {
  const TeKudasaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TeScreen(
      title: 'Prośba – ～てください',
      lessonId: 'teKudasai',
      sections: [
        _Section(
          title: '～て ください – proszę zrób',
          color: Color(0xFFEF6C00),
          description: 'Forma て + ください to prośba o wykonanie czynności.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'forma て', Color(0xFF5C6BC0)),
              _Part('ください', 'proszę', Color(0xFFEF6C00)),
            ]),
          ],
        ),
      ],
    );
  }
}

class NaideKudasaiScreen extends StatelessWidget {
  const NaideKudasaiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TeScreen(
      title: 'Prośba „nie rób” – ～ないでください',
      lessonId: 'naideKudasai',
      sections: [
        _Section(
          title: '～ないで ください – proszę nie robić',
          color: Color(0xFF8E24AA),
          description: 'Przeczenie czasownika (ない) + でください. '
              'たべる → たべない → たべないでください.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'forma ない', Color(0xFF5C6BC0)),
              _Part('で', null, Color(0xFF546E7A)),
              _Part('ください', 'proszę', Color(0xFF8E24AA)),
            ]),
          ],
        ),
      ],
    );
  }
}

class TeKaraScreen extends StatelessWidget {
  const TeKaraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TeScreen(
      title: 'Zaraz po – ～てから',
      lessonId: 'teKara',
      sections: [
        _Section(
          title: '〜てから、kolejna czynność',
          color: Color(0xFFEF6C00),
          description: 'Pierwsza rzecz w formie て + から, potem druga '
              'czynność. Oznacza „zaraz po tym, jak…”.',
          patterns: [
            _Pattern([
              _Part('czasownik', 'forma て', Color(0xFF5C6BC0)),
              _Part('から、', 'zaraz po', Color(0xFFEF6C00)),
              _Part('druga czynność', null, Color(0xFF00897B)),
            ]),
          ],
        ),
      ],
    );
  }
}

class _TeScreen extends StatelessWidget {
  const _TeScreen({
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

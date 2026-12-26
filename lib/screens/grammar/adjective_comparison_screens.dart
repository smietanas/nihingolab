import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../models/lesson.dart';
import '../general/lesson_layout.dart';

class KuteScreen extends StatelessWidget {
  const KuteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ComparisonScreen(
      title: 'Łączenie przymiotników – ～くて、～で',
      lessonId: 'kute',
      description:
          'Jeżeli chcemy użyć więcej niż jednego przymiotnika, '
          'np. coś opisujemy, możemy połączyć przymiotniki. '
          'W zależności od kolejności przymiotniki い oraz な '
          'łązymy w taki sposób:',
      sections: [
        _Section(
          title: 'い → くて',
          color: Color(0xFF5C6BC0),
          description: 'Przymiotniki い: odcinamy い i dodajemy くて.',
          strikeI: true,
          patterns: [
            _Pattern([
              _Part('い-przymiotnik', 'końcówka い', Color(0xFF5C6BC0)),
              _Part('→', null, Color(0xFF546E7A)),
              _Part('くて', 'i (łącznik)', Color(0xFF00897B), romaji: 'kute'),
            ]),
          ],
        ),
        _Section(
          title: 'な → で',
          color: Color(0xFFEF6C00),
          description: 'Przymiotniki な: odcinamy な i dodajemy で.',
          patterns: [
            _Pattern([
              _Part('な-przymiotnik', 'końcówka な', Color(0xFFEF6C00)),
              _Part('→', null, Color(0xFF546E7A)),
              _Part('で', 'i (łącznik)', Color(0xFF00897B), romaji: 'de'),
            ]),
          ],
        ),
      ],
    );
  }
}

class IchibanScreen extends StatelessWidget {
  const IchibanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ComparisonScreen(
      title: 'Najbardziej – いちばん',
      lessonId: 'ichiban',
      description:
          'Używamy, jeżeli chcemy powiedzieć „Najbardziej”. '
          'Zazwyczaj łączymy z (のなか)で.',
      sections: [
        _Section(
          title: 'いちばん / (のなか)で',
          color: Color(0xFF8E24AA),
          description:
              'いちばん to „najbardziej / numer 1”. '
              '(のなか)で oznacza „spośród”. Często zapisuje się '
              'skrótowo tylko で.',
          patterns: [
            _Pattern([
              _Part(
                '(のなか)で',
                'spośród',
                Color(0xFF5C6BC0),
                romaji: '(no naka) de',
              ),
              _Part(
                'いちばん',
                'najbardziej',
                Color(0xFF8E24AA),
                romaji: 'ichiban',
              ),
            ]),
          ],
        ),
        _Section(
          title: 'Więcej przykładów',
          color: Color(0xFF00897B),
          description: 'いちばん z różnymi przymiotnikami i rzeczownikami.',
          patterns: [
            _Pattern([
              _Part(
                'にほんごが いちばん すきです。',
                'Japoński jest moim ulubionym językiem.',
                Color(0xFF00897B),
              ),
            ]),
            _Pattern([
              _Part(
                'この ケーキが いちばん おいしいです。',
                'To ciasto jest najpyszniejsze.',
                Color(0xFF00897B),
              ),
            ]),
            _Pattern([
              _Part(
                'ともだちの なかで いちばん やさしいです。',
                'Wśród przyjaciół jest najżyczliwszy.',
                Color(0xFF00897B),
              ),
            ]),
            _Pattern([
              _Part(
                'いちばん たかい やまは ふじさんです。',
                'Najwyższą górą jest Fuji.',
                Color(0xFF00897B),
              ),
            ]),
          ],
        ),
      ],
    );
  }
}

class YoriScreen extends StatelessWidget {
  const YoriScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ComparisonScreen(
      title: 'Porównywanie より・ほうが',
      lessonId: 'yori',
      sections: [
        _Section(
          title: 'より – niż',
          color: Color(0xFF00897B),
          description:
              'Rzeczownik 1 jest bardziej jakiś tam niż '
              'Rzeczownik 2.',
          patterns: [
            _Pattern([
              _Part('rzeczownik 1', 'podmiot', Color(0xFF5C6BC0)),
              _Part('は', null, Color(0xFF546E7A), romaji: 'wa'),
              _Part('rzeczownik 2', 'punkt odniesienia', Color(0xFFEF6C00)),
              _Part('より', 'niż', Color(0xFF8E24AA), romaji: 'yori'),
              _Part('przymiotnik', null, Color(0xFF00897B)),
              _Part('です', null, Color(0xFF546E7A), romaji: 'desu'),
            ]),
          ],
        ),
        _Section(
          title: 'のほうが – bardziej / raczej',
          color: Color(0xFFEF6C00),
          description:
              'Samodzielna forma porównania. Używamy jej zwykle '
              'wtedy, gdy temat jest już znany i rozmówcy o nim '
              'rozmawiali.',
          patterns: [
            _Pattern([
              _Part('rzeczownik 1', 'podmiot', Color(0xFF5C6BC0)),
              _Part('のほうが', 'bardziej', Color(0xFFEF6C00), romaji: 'no houga'),
              _Part('przymiotnik', null, Color(0xFF00897B)),
              _Part('です', null, Color(0xFF546E7A)),
            ]),
          ],
        ),
        _Section(
          title: 'より + のほうが – mocne podkreślenie',
          color: Color(0xFF8E24AA),
          description:
              'Aby podkreślić porównanie, można w jednym zdaniu '
              'użyć jednocześnie より i ほうが.',
          patterns: [
            _Pattern([
              _Part('rzeczownik 2', 'niż', Color(0xFF8E24AA)),
              _Part('より', 'niż', Color(0xFF8E24AA), romaji: 'yori'),
              _Part('rzeczownik 1', 'bardziej', Color(0xFF5C6BC0)),
              _Part('のほうが', null, Color(0xFFEF6C00)),
              _Part('przymiotnik', null, Color(0xFF00897B)),
            ]),
          ],
        ),
        _Section(
          title: 'どちらが – które z dwojga?',
          color: Color(0xFF8E24AA),
          description: 'Pytanie porównawcze: X と X と どちらが …?',
          patterns: [
            _Pattern([
              _Part(
                'X と X と',
                'dwa wyrazy',
                Color(0xFF5C6BC0),
                romaji: 'X to X to',
              ),
              _Part('どちらが', 'które', Color(0xFF8E24AA), romaji: 'dochira ga'),
              _Part('przymiotnik', null, Color(0xFF00897B)),
              _Part('ですか', null, Color(0xFF546E7A), romaji: 'desu ka'),
            ]),
          ],
        ),
      ],
    );
  }
}

class _ComparisonScreen extends StatelessWidget {
  const _ComparisonScreen({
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
                  child: _StrikeText(
                    text: section.title,
                    enabled: section.strikeI,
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
                _StrikeText(
                  text: section.description,
                  enabled: section.strikeI,
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.8),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                for (final pattern in section.patterns)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        for (final part in pattern.parts)
                          _chip(part, section.strikeI),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(_Part part, bool strikeI) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: part.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: part.color.withValues(alpha: 0.35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _StrikeText(
            text: part.text,
            enabled: strikeI,
            style: TextStyle(
              color: part.color,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          if ((part.romaji != null && AppSettings.instance.showRomaji) ||
              part.note != null)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (part.romaji != null && AppSettings.instance.showRomaji)
                  Text(
                    part.romaji!,
                    style: TextStyle(
                      color: part.color.withValues(alpha: 0.7),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                if (part.romaji != null &&
                    AppSettings.instance.showRomaji &&
                    part.note != null)
                  const SizedBox(width: 6),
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
        ],
      ),
    );
  }
}

class _StrikeText extends StatelessWidget {
  const _StrikeText({
    required this.text,
    required this.style,
    required this.enabled,
  });

  final String text;
  final TextStyle style;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled || !text.contains('い')) {
      return Text(text, style: style);
    }

    final spans = <TextSpan>[];
    for (final part in text.split('い')) {
      spans.add(TextSpan(text: part));
      spans.add(
        const TextSpan(
          text: 'い',
          style: TextStyle(decoration: TextDecoration.lineThrough),
        ),
      );
    }
    spans.removeLast();

    return Text.rich(TextSpan(style: style, children: spans));
  }
}

class _Part {
  const _Part(this.text, this.note, this.color, {this.romaji});

  final String text;
  final String? note;
  final Color color;
  final String? romaji;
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
    this.strikeI = false,
  });

  final String title;
  final Color color;
  final String description;
  final List<_Pattern> patterns;
  final bool strikeI;
}

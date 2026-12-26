import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../models/lesson.dart';
import '../general/lesson_layout.dart';

class NominalizationScreen extends StatelessWidget {
  const NominalizationScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);
  static const Color _border = Color(0xFFE6CFA8);

  static const List<_WordRow> _words = [
    _WordRow('すき', 'suki', 'lubić'),
    _WordRow('きらい', 'kirai', 'nie lubić'),
    _WordRow('にがて', 'nigate', 'być słabym w czymś'),
    _WordRow('じょうず', 'jouzu', 'być dobrym w czymś'),
    _WordRow('へた', 'heta', 'być słabym w czymś'),
    _WordRow('うまい', 'umai', 'być dobrym / świetnie coś robić'),
  ];

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: 'Nominalizacja こと・の',
      description: '',
      sections: const [],
      examples: const [],
      questions: const [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'nominalizacja',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Nominalizacja こと・の',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _card(
              title: 'Definicja',
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nominalizacja (こと・の) – to zamiana czasownika lub '
                    'całego zdania w rzeczownik. Dzięki temu możemy mówić '
                    'o czynności jako o rzeczy, zjawisku lub fakcie.',
                    style: TextStyle(color: _text, fontSize: 13.5, height: 1.5),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'こと – nominalizuje czynność lub fakt, często w znaczeniu '
                    'ogólnym, abstrakcyjnym.',
                    style: TextStyle(
                      color: Color(0xFF5C6BC0),
                      fontSize: 13.5,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'の – również zamienia czynność w rzeczownik, ale częściej '
                    'odnosi się do czegoś konkretnego, co obserwujemy '
                    'lub czego doświadczamy.',
                    style: TextStyle(
                      color: Color(0xFF00897B),
                      fontSize: 13.5,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            _card(
              title: 'Konstrukcja',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 6,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: const [
                      _Chip('czasownik', 'forma słownikowa', Color(0xFF5C6BC0)),
                      _Chip('', 'の / こと', Color(0xFF00897B)),
                      _Chip('', 'が', Color(0xFF546E7A)),
                      _Chip(
                        'すき・きらい・じょうず…',
                        'przymiotnik / wyrażenie',
                        Color(0xFFEF6C00),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Dopełnienie / informacja + の・こと + が + すき…',
                    style: TextStyle(
                      color: _text.withValues(alpha: 0.75),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            _card(
              title: 'すき・きらい・じょうず・へた・うまい・とくい',
              child: Column(
                children: [
                  for (var index = 0; index < _words.length; index++)
                    _wordRow(_words[index], index.isEven),
                ],
              ),
            ),
            _card(
              title: 'こと / の',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  _Rule('〜こと', [
                    'tylko z czasownikami',
                    'na końcu zdania można',
                    '〜ことが できる / 〜ことが すきです',
                    'w środku zdania mało naturalne',
                  ], Color(0xFF5C6BC0)),
                  SizedBox(height: 10),
                  _Rule('〜の', [
                    'można z przymiotnikami i czasownikami',
                    'zawsze jako łącznik w zdaniu',
                    'np. すき, きらい, じょうず, にがて',
                  ], Color(0xFF00897B)),
                ],
              ),
            ),
            _card(
              title: 'Więcej przykładów z こと',
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Example(
                    'にほんごを べんきょうすることが すきです。',
                    'Lubię uczyć się japońskiego.',
                  ),
                  _Example('えいがを みることが すきです。', 'Lubię oglądać filmy.'),
                  _Example('ここで はたらくことが できます。', 'Można tu pracować.'),
                  _Example(
                    'やくそくを わすれることは よくないです。',
                    'Zapominanie o obietnicach jest złe.',
                  ),
                  _Example(
                    'くるまを うんてんすることが じょうずです。',
                    'Dobrze umiem prowadzić samochód.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({required String title, required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: _accent,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _wordRow(_WordRow word, bool shaded) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: shaded ? _accent.withValues(alpha: 0.04) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 74),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF5C6BC0).withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xFF5C6BC0).withValues(alpha: 0.35),
              ),
            ),
            child: Text(
              word.japanese,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF5C6BC0),
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              AppSettings.instance.showRomaji
                  ? '${word.romaji} – ${word.polish}'
                  : word.polish,
              style: const TextStyle(color: _text, fontSize: 13.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.top, this.bottom, this.color);

  final String top;
  final String bottom;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (top.isNotEmpty)
            Text(
              top,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          Text(
            bottom,
            style: TextStyle(
              color: top.isEmpty ? color : color.withValues(alpha: 0.75),
              fontSize: top.isEmpty ? 13 : 10.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule(this.title, this.lines, this.color);

  final String title;
  final List<String> lines;
  final Color color;

  static const Color _text = Color(0xFF5C4632);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          for (final line in lines)
            Text(
              '• $line',
              style: const TextStyle(color: _text, fontSize: 13, height: 1.5),
            ),
        ],
      ),
    );
  }
}

class _Example extends StatelessWidget {
  const _Example(this.japanese, this.polish);

  final String japanese;
  final String polish;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            japanese,
            style: const TextStyle(
              color: Color(0xFF5C6BC0),
              fontSize: 14,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
          Text(
            polish,
            style: const TextStyle(
              color: Color(0xFF5C4632),
              fontSize: 12.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _WordRow {
  const _WordRow(this.japanese, this.romaji, this.polish);

  final String japanese;
  final String romaji;
  final String polish;
}

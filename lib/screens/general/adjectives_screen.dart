import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../data/adjectives_lesson.dart';
import 'lesson_layout.dart';

const Color _iColor = Color(0xFF5C6BC0);
const Color _naColor = Color(0xFF00897B);

class AdjectivesScreen extends StatelessWidget {
  const AdjectivesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LessonLayout(
      lesson: adjectivesLesson,
      lessonId: 'adjectives',
      lessonContent: const _AdjectivesContent(),
    );
  }
}

class _AdjectivesContent extends StatelessWidget {
  const _AdjectivesContent();

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  static const List<Color> _palette = [
    Color(0xFF5C6BC0),
    Color(0xFF00897B),
    Color(0xFFEF6C00),
    Color(0xFF8E24AA),
    Color(0xFF00838F),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _AdjectiveText(
            text: 'Przymiotniki い i な',
            style: TextStyle(
              color: _accent,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          _card(
            color: _palette[0],
            title: 'Istnieją dwa typy przymiotników',
            description:
                'い-przymiotniki kończą się na い (romaji: -i).\n'
                'な-przymiotniki mają różne zakończenia, pochodzą od '
                'rzeczowników i przed rzeczownikiem wymagają な.',
            rows: const [
              _Row('おいしい', 'oishii', 'smaczny (い)'),
              _Row('ひまな', 'hima na', 'mieć wolny czas (な)'),
            ],
          ),
          _card(
            color: _palette[1],
            title: 'Czas teraźniejszy – oznajmujące',
            description:
                'い: dodajemy です.\nな: pomijamy な i dodajemy です.',
            rows: const [
              _Row('おいしいです。', 'Oishii desu.', 'Jest smaczne.'),
              _Row('さむいです。', 'Samui desu.', 'Jest zimno.'),
              _Row(
                'このドレスは きれいです。',
                'Kono doresu wa kirei desu.',
                'Ta sukienka jest piękna.',
              ),
              _Row(
                'にほんごは かんたんです。',
                'Nihongo wa kantan desu.',
                'Japoński jest łatwy.',
              ),
            ],
          ),
          _card(
            color: _palette[2],
            title: 'Odmiana い-przymiotników (たかい)',
            rows: const [
              _Row('たかい', 'takai', 'teraźniejsza: wysoki, drogi'),
              _Row('たかかった', 'takakatta', 'przeszła: był wysoki'),
              _Row('たかくない', 'takakunai', 'przeczenie: nie jest wysoki'),
              _Row(
                'たかくなかった',
                'takakunakatta',
                'przeczenie przeszłe: nie był wysoki',
              ),
            ],
          ),
          _card(
            color: _palette[3],
            title: 'Odmiana な-przymiotników (しずか)',
            rows: const [
              _Row('しずか', 'shizuka', 'teraźniejsza: cichy'),
              _Row('しずかでした', 'shizuka deshita', 'przeszła: był cichy'),
              _Row(
                'しずかじゃない',
                'shizuka ja nai',
                'przeczenie: nie jest cichy',
              ),
              _Row(
                'しずかじゃなかった',
                'shizuka ja nakatta',
                'przeczenie przeszłe: nie był cichy',
              ),
            ],
          ),
          _card(
            color: _palette[4],
            title: 'Przysłówek z przymiotnika',
            description:
                'い: zamieniamy い na く.\nな: zamieniamy な na に.',
            rows: const [
              _Row('あまい → あまく', 'amai → amaku', 'słodko'),
              _Row('しずかな → しずかに', 'shizuka na → shizuka ni', 'cicho'),
              _Row(
                'しずかにしてください。',
                'Shizuka ni shite kudasai.',
                'Proszę bądź cicho.',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _card({
    required Color color,
    required String title,
    String? description,
    required List<_Row> rows,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
                  child: _AdjectiveText(
                    text: title,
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
          if (description != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: _AdjectiveText(
                text: description,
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
                for (var index = 0; index < rows.length; index++)
                  _row(rows[index], color, index.isEven),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(_Row row, Color color, bool shaded) {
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
            constraints: const BoxConstraints(minWidth: 120),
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
                      fontSize: 13.5,
                      height: 1.35,
                    ),
                  ),
                const SizedBox(height: 2),
                Text(
                  row.note,
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.6),
                    fontSize: 11.5,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AdjectiveText extends StatelessWidget {
  const _AdjectiveText({required this.text, required this.style});

  final String text;
  final TextStyle style;

  static final RegExp _pattern = RegExp(r'(い|な)');

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    var lastIndex = 0;

    for (final match in _pattern.allMatches(text)) {
      if (match.start > lastIndex) {
        spans.add(TextSpan(text: text.substring(lastIndex, match.start)));
      }
      final character = match.group(0)!;
      spans.add(
        TextSpan(
          text: character,
          style: TextStyle(
            color: character == 'い' ? _iColor : _naColor,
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

class _Row {
  const _Row(this.japanese, this.romaji, this.note);

  final String japanese;
  final String romaji;
  final String note;
}

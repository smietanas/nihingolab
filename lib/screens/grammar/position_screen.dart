import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../models/lesson.dart';
import '../general/lesson_layout.dart';

class PositionScreen extends StatelessWidget {
  const PositionScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  static const List<_PositionWord> _words = [
    _PositionWord('うえ', 'ue', 'nad, ponad, na'),
    _PositionWord('した', 'shita', 'pod, poniżej, dół'),
    _PositionWord('ひだり', 'hidari', 'lewo, na lewo'),
    _PositionWord('みぎ', 'migi', 'prawo, na prawo'),
    _PositionWord('うしろ', 'ushiro', 'z tyłu, za'),
    _PositionWord('まえ', 'mae', 'z przodu, przed'),
    _PositionWord('なか', 'naka', 'w, w środku'),
    _PositionWord('あいだ', 'aida', 'pomiędzy'),
    _PositionWord('ちかく', 'chikaku', 'blisko'),
    _PositionWord('となり', 'tonari', 'obok, w pobliżu'),
    _PositionWord('まわり', 'mawari', 'w okolicy'),
  ];

  static const List<_PositionPattern> _patterns = [
    _PositionPattern(
      label: 'Zdanie z あります／います',
      parts: [
        _PositionPart('Co', 'podmiot', Color(0xFF5C6BC0)),
        _PositionPart('が', null, Color(0xFF546E7A), romaji: 'ga'),
        _PositionPart('odniesienie', 'punkt odniesienia', Color(0xFFEF6C00)),
        _PositionPart('の', null, Color(0xFF8E24AA), romaji: 'no'),
        _PositionPart('pozycja', 'słowo położenia', Color(0xFF00897B)),
        _PositionPart('に', null, Color(0xFF5C6BC0), romaji: 'ni'),
        _PositionPart('あります／います', 'istnienie', Color(0xFF2E7D32)),
      ],
    ),
    _PositionPattern(
      label: 'Pytanie o miejsce – (odniesienie) の pozycja に なに が あります',
      parts: [
        _PositionPart('odniesienie', 'punkt odniesienia', Color(0xFFEF6C00)),
        _PositionPart('の', null, Color(0xFF8E24AA), romaji: 'no'),
        _PositionPart('pozycja', 'słowo położenia', Color(0xFF00897B)),
        _PositionPart('に', null, Color(0xFF5C6BC0), romaji: 'ni'),
        _PositionPart('なに', 'co', Color(0xFF5C6BC0), romaji: 'nani'),
        _PositionPart('が', null, Color(0xFF546E7A), romaji: 'ga'),
        _PositionPart('あります', 'jest / znajduje się', Color(0xFF2E7D32)),
      ],
    ),
    _PositionPattern(
      label: 'Zdanie z です',
      parts: [
        _PositionPart('Co', 'podmiot', Color(0xFF5C6BC0)),
        _PositionPart('は', null, Color(0xFF546E7A), romaji: 'wa'),
        _PositionPart('odniesienie', 'punkt odniesienia', Color(0xFFEF6C00)),
        _PositionPart('の', null, Color(0xFF8E24AA), romaji: 'no'),
        _PositionPart('pozycja', 'słowo położenia', Color(0xFF00897B)),
        _PositionPart('です', null, Color(0xFF2E7D32), romaji: 'desu'),
      ],
    ),
    _PositionPattern(
      label: 'Przydawka',
      parts: [
        _PositionPart('punkt odniesienia', null, Color(0xFFEF6C00)),
        _PositionPart('の', null, Color(0xFF8E24AA), romaji: 'no'),
        _PositionPart('pozycja', 'słowo położenia', Color(0xFF00897B)),
        _PositionPart('の', null, Color(0xFF8E24AA), romaji: 'no'),
        _PositionPart('rzeczownik', null, Color(0xFF5C6BC0)),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const lesson = Lesson(
      title: 'Położenie względem czegoś',
      description: '',
      sections: [],
      examples: [],
      questions: [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'pozycja',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Położenie względem czegoś',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _card(
              title: 'Słownictwo położenia',
              color: const Color(0xFF5C6BC0),
              child: Column(
                children: [
                  for (var index = 0; index < _words.length; index++)
                    _wordRow(_words[index], index.isEven),
                ],
              ),
            ),
            _card(
              title: 'Formy określania pozycji',
              color: const Color(0xFF00897B),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var index = 0; index < _patterns.length; index++) ...[
                    if (index > 0) const SizedBox(height: 12),
                    Text(
                      _patterns[index].label,
                      style: const TextStyle(
                        color: _accent,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          for (
                            var partIndex = 0;
                            partIndex < _patterns[index].parts.length;
                            partIndex++
                          ) ...[
                            if (partIndex > 0) const SizedBox(width: 6),
                            _chip(_patterns[index].parts[partIndex]),
                          ],
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({
    required String title,
    required Color color,
    required Widget child,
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
                  child: Text(
                    title,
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
          Container(height: 1, color: color.withValues(alpha: 0.15)),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _wordRow(_PositionWord word, bool shaded) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: shaded
            ? const Color(0xFF5C6BC0).withValues(alpha: 0.04)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 84),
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

  Widget _chip(_PositionPart part) {
    final hasRomaji = part.romaji != null && AppSettings.instance.showRomaji;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: part.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: part.color.withValues(alpha: 0.35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            part.text,
            style: TextStyle(
              color: part.color,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (hasRomaji || part.note != null) ...[
            const SizedBox(height: 2),
            Text(
              hasRomaji ? part.romaji! : part.note!,
              style: TextStyle(
                color: part.color.withValues(alpha: 0.75),
                fontSize: 9.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PositionPattern {
  const _PositionPattern({required this.label, required this.parts});

  final String label;
  final List<_PositionPart> parts;
}

class _PositionPart {
  const _PositionPart(this.text, this.note, this.color, {this.romaji});

  final String text;
  final String? note;
  final Color color;
  final String? romaji;
}

class _PositionWord {
  const _PositionWord(this.japanese, this.romaji, this.polish);

  final String japanese;
  final String romaji;
  final String polish;
}

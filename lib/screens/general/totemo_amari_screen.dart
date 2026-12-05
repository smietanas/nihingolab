import 'package:flutter/material.dart';

import '../../models/lesson.dart';
import 'lesson_layout.dart';

class TotemoAmariScreen extends StatelessWidget {
  const TotemoAmariScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: 'Bardzo i nie bardzo',
      description: '',
      sections: const [],
      examples: const [],
      questions: const [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'totemoAmari',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Bardzo i nie bardzo',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _card(
              color: Color(0xFFC62828),
              word: 'とても',
              romaji: '（とても）',
              meaning: 'bardzo',
              rows: const [
                _Example(
                  'ペキンは とても さむいです。',
                  'Pekin wa totemo samui desu.',
                  'W Pekinie jest bardzo zimno.',
                ),
                _Example(
                  'これは とても ゆうめいな えいがです。',
                  'Kore wa totemo yuumei na eiga desu.',
                  'To bardzo znany film.',
                ),
              ],
            ),
            _card(
              color: Color(0xFF1E88E5),
              word: 'あまり',
              romaji: '（あまり）',
              meaning: 'nie bardzo / niezbyt',
              rows: const [
                _Example(
                  'シャンハイは あまり さむくないです。',
                  'Shanhai wa amari samukunai desu.',
                  'W Szanghaju nie jest zbyt zimno.',
                ),
                _Example(
                  'さくらだいがくは あまり ゆうめいな だいがくじゃ ありません。',
                  'Sakura daigaku wa amari yuumei na daigaku ja arimasen.',
                  'Uniwersytet Sakura nie jest zbyt znanym uniwersytetem.',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({
    required Color color,
    required String word,
    required String romaji,
    required String meaning,
    required List<_Example> rows,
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: color.withValues(alpha: 0.35)),
                  ),
                  child: Text(
                    word,
                    style: TextStyle(
                      color: color,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '$romaji – $meaning',
                    style: const TextStyle(
                      color: _text,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(height: 1, color: color.withValues(alpha: 0.15)),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final row in rows)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          row.japanese,
                          style: TextStyle(
                            color: color,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                        Text(
                          row.romaji,
                          style: TextStyle(
                            color: _text.withValues(alpha: 0.7),
                            fontSize: 12,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        Text(
                          row.polish,
                          style: const TextStyle(
                            color: _text,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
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
}

class _Example {
  const _Example(this.japanese, this.romaji, this.polish);

  final String japanese;
  final String romaji;
  final String polish;
}

import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../models/lesson.dart';
import 'lesson_layout.dart';

class CosKiedysScreen extends StatelessWidget {
  const CosKiedysScreen({super.key});

  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);
  static const Color _border = Color(0xFFE6CFA8);

  static const Color _doko = Color(0xFFAD5C00);
  static const Color _nani = Color(0xFFD25A6B);
  static const Color _dare = Color(0xFFE88F9E);
  static const Color _itsu = Color(0xFF9B7BB8);

  @override
  Widget build(BuildContext context) {
    final lesson = Lesson(
      title: 'Coś, kiedyś, gdzieś itp.',
      description: '',
      sections: const [],
      examples: const [],
      questions: const [],
    );

    return LessonLayout(
      lesson: lesson,
      lessonId: 'cosKiedys',
      lessonContent: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Coś, kiedyś, gdzieś itp.',
              style: TextStyle(
                color: _accent,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _card(
              title: 'Gdzieś / Coś / Ktoś / Kiedyś',
              words: const [
                _Word('どこか', 'で・に', 'Gdzieś', _doko),
                _Word('なにか', null, 'Coś', _nani),
                _Word('だれか', 'と', 'Ktoś', _dare),
                _Word('いつか', null, 'Kiedyś', _itsu),
              ],
              examples: const [
                _Example(
                  'どようび、どこかに いきます。',
                  'Doyoubi, doko ka ni ikimasu.',
                  'W sobotę gdzieś sobie pójdę.',
                ),
                _Example(
                  'なにか のみますか？',
                  'Nani ka nomimasu ka?',
                  'Czy się czegoś napijesz?',
                ),
                _Example(
                  'だれか ほんを よみます。',
                  'Dare ka hon o yomimasu.',
                  'Ktoś czyta książkę.',
                ),
                _Example(
                  'いつか にほんに いきます。',
                  'Itsu ka nihon ni ikimasu.',
                  'Kiedyś pojadę do Japonii.',
                ),
              ],
            ),
            _card(
              title: 'Nigdzie / Nic / Nikt / Zawsze',
              words: const [
                _Word('どこも', null, 'Nigdzie', _doko),
                _Word('なにも', null, 'Nic', _nani),
                _Word('だれも', null, 'Nikt', _dare),
                _Word('いつも', null, 'Zawsze', _itsu),
              ],
              examples: const [
                _Example(
                  'あした どこも いきません。',
                  'Ashita doko mo ikimasen.',
                  'Jutro donikąd nie idę.',
                ),
                _Example(
                  'あさごはんに なにも たべませんでした。',
                  'Asagohan ni nani mo tabemasen deshita.',
                  'Na śniadanie nic nie zjadłem.',
                ),
                _Example(
                  'だれも きょうとに いきません。',
                  'Dare mo Kyouto ni ikimasen.',
                  'Nikt nie jedzie do Kioto.',
                ),
                _Example(
                  'いつも くるまに のります。',
                  'Itsumo kuruma ni norimasu.',
                  'Zawsze jeżdżę samochodem.',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({
    required String title,
    required List<_Word> words,
    required List<_Example> examples,
  }) {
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
          for (final word in words) _wordRow(word),
          const SizedBox(height: 10),
          Container(height: 1, color: _border),
          const SizedBox(height: 10),
          for (final example in examples) _exampleRow(example),
        ],
      ),
    );
  }

  Widget _wordRow(_Word word) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: word.color,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Text(
                    word.japanese,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (word.suffix != null) ...[
                    const SizedBox(width: 6),
                    Text(
                      word.suffix!,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: Text(
              word.polish,
              style: TextStyle(
                color: word.color,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _exampleRow(_Example example) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            example.japanese,
            style: const TextStyle(
              color: _accent,
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          if (AppSettings.instance.showRomaji)
            Text(
              example.romaji,
              style: TextStyle(
                color: _text.withValues(alpha: 0.65),
                fontSize: 11.5,
                fontStyle: FontStyle.italic,
              ),
            ),
          Text(
            example.polish,
            style: const TextStyle(
              color: _text,
              fontSize: 12.5,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class _Word {
  const _Word(this.japanese, this.suffix, this.polish, this.color);

  final String japanese;
  final String? suffix;
  final String polish;
  final Color color;
}

class _Example {
  const _Example(this.japanese, this.romaji, this.polish);

  final String japanese;
  final String romaji;
  final String polish;
}

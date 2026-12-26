import 'dart:math';

import 'package:flutter/material.dart';

import '../../components/bottom_menu.dart';
import '../../data/default_examples.dart';

class BurzaQuizScreen extends StatefulWidget {
  const BurzaQuizScreen({super.key});

  @override
  State<BurzaQuizScreen> createState() => _BurzaQuizScreenState();
}

class _BurzaQuizScreenState extends State<BurzaQuizScreen> {
  static const Color _accent = Color(0xFF8C5A2B);
  static const Color _text = Color(0xFF5C4632);
  static const Color _border = Color(0xFFE6CFA8);
  static const Color _green = Color(0xFF2E7D32);

  static const List<_BurzaQuestion> _curated = [
    _BurzaQuestion(
      'Jak będzie wyglądać Prośba „nie rób”?',
      'ないでください',
      'Naide kudasai',
    ),
    _BurzaQuestion('5 napoi – jaki klasyfikator?', 'ごはい', 'gohai'),
    _BurzaQuestion('5 lat – jak powiedzieć wiek?', 'ごさい', 'gosai'),
    _BurzaQuestion('Co robi partykuła が?', 'oznacza podmiot zdania', 'ga'),
    _BurzaQuestion('Co robi partykuła は?', 'oznacza temat zdania', 'wa'),
    _BurzaQuestion(
      'Co robi partykuła を?',
      'oznacza dopełnienie (cel czynności)',
      'wo',
    ),
    _BurzaQuestion(' Co robi partykuła に?', 'cel, miejsce, czas', 'ni'),
    _BurzaQuestion('Kiedy używamy います?', 'dla istot żywych', 'imasu'),
    _BurzaQuestion('Kiedy używamy あります?', 'dla rzeczy nieżywych', 'arimasu'),
    _BurzaQuestion('Jak powiedzieć „chcę jeść”?', 'たべたいです', 'tabetaidesu'),
    _BurzaQuestion(
      'Jak powiedzieć „chcę samochód”?',
      'くるまが ほしいです',
      'kurumaga hoshiidesu',
    ),
    _BurzaQuestion('Jak zaproponować „chodźmy”?', 'いきましょう', 'ikimashou'),
    _BurzaQuestion('Jak zapytać „może pójdziemy?”', 'いきませんか', 'ikimasenka'),
    _BurzaQuestion(
      'Jak powiedzieć „czytam (właśnie)”?',
      'ほんを よんでいます',
      'honwo yondeimasu',
    ),
    _BurzaQuestion(
      'Jak powiedzieć „mam psa”?',
      'いぬを もっています',
      'inuwo moteimasu',
    ),
    _BurzaQuestion(
      'Jak powiedzieć „zrobiło się zimno”?',
      'さむく なりました',
      'samuku narimashita',
    ),
    _BurzaQuestion('Jak powiedzieć „najbardziej”?', 'いちばん', 'ichiban'),
    _BurzaQuestion(
      'Nominalizacja こと służy do…',
      'zamiany czynności/faktu w rzeczownik',
      'koto',
    ),
    _BurzaQuestion(
      'Kiedy używamy ～たことがあります?',
      'gdy opowiadamy o doświadczeniach z przeszłości',
      'ta koto ga arimasu',
    ),
    _BurzaQuestion('Jak powiedzieć „przed” (～まえに)?', '～まえに', 'maeni'),
    _BurzaQuestion('Jak powiedzieć „kiedy…” (～とき)?', '～とき', 'toki'),
    _BurzaQuestion('Jak powiedzieć „ponieważ” (～から)?', '～から', 'kara'),
    _BurzaQuestion(
      'Jak powiedzieć „nie mogę” (～てはいけません)?',
      '～てはいけません',
      'te wa ikemasen',
    ),
    _BurzaQuestion(
      'Jak powiedzieć „można” (～てもいいです)?',
      '～てもいいです',
      'te mo iidesu',
    ),
    _BurzaQuestion('Forma て czasownika たべる to…', 'たべて', 'tabete'),
    _BurzaQuestion('Forma て czasownika かく to…', 'かいて', 'kaite'),
    _BurzaQuestion('Forma ない czasownika たべる to…', 'たべない', 'tabenai'),
    _BurzaQuestion('Czas przeszły czasownika いく to…', 'いった', 'itta'),
    _BurzaQuestion('Czas przeszły przymiotnika たかい to…', 'たかかった', 'takakatta'),
    _BurzaQuestion('Przeczenie przymiotnika い (たかい) to…', 'たかくない', 'takakunai'),
    _BurzaQuestion(
      'Przeczucie ね oznacza…',
      'szukanie potwierdzenia / „prawda?”',
      'ne',
    ),
    _BurzaQuestion(
      'Końcówka よ oznacza…',
      'podkreślenie informacji / „mówię ci”',
      'yo',
    ),
    _BurzaQuestion('Jak powiedzieć „na” (na rzecz)?', 'うえ', 'ue'),
    _BurzaQuestion('Jak powiedzieć „pod”?', 'した', 'shita'),
    _BurzaQuestion(' Jak powiedzieć „obok”?', 'となり', 'tonari'),
    _BurzaQuestion(
      'Pytanie o pozycję: (odniesienie) の pozycja に…',
      'なに が あります',
      'nani ga arimasu',
    ),
  ];

  static const Set<String> _excludedLessonIds = <String>{'pytania', 'zdania'};

  static List<_BurzaQuestion> get _generated {
    final questions = <_BurzaQuestion>[];
    for (final entry in defaultExamples.entries) {
      if (_excludedLessonIds.contains(entry.key)) continue;
      for (final example in entry.value.take(2)) {
        if (example.translation.trim().isEmpty ||
            example.japanese.trim().isEmpty) {
          continue;
        }
        questions.add(
          _BurzaQuestion(
            'Jak po japońsku: „${example.translation}”?',
            example.japanese,
            example.romaji,
          ),
        );
      }
    }
    return questions;
  }

  final Random _random = Random();
  late final List<_BurzaQuestion> _questions = <_BurzaQuestion>[
    ..._curated,
    ..._generated,
  ];
  late int _index = _random.nextInt(_questions.length);
  bool _revealed = false;
  int _solved = 0;

  _BurzaQuestion get _current => _questions[_index];

  void _next() {
    var next = _index;
    while (next == _index && _questions.length > 1) {
      next = _random.nextInt(_questions.length);
    }
    setState(() {
      _index = next;
      _revealed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF4),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBF4), Color(0xFFF3E2C6)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 24, 4),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                      color: _accent,
                      tooltip: 'Wróć',
                    ),
                    const SizedBox(width: 4),
                    const Expanded(
                      child: Text(
                        'Burza',
                        style: TextStyle(
                          color: _accent,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      'Odkrytych: $_solved',
                      style: const TextStyle(
                        color: _green,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Pytanie ${_index + 1} z ${_questions.length}',
                        style: const TextStyle(
                          color: Color(0xFF8E8E8E),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.96),
                          borderRadius: BorderRadius.circular(24),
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
                              _current.prompt,
                              style: const TextStyle(
                                color: _accent,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 20),
                            if (_revealed)
                              Container(
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8F5E9),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: _green),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      _current.answer,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: _green,
                                        fontSize: 26,
                                        fontWeight: FontWeight.w700,
                                        height: 1.4,
                                      ),
                                    ),
                                    if (_current.reading.isNotEmpty) ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        _current.reading,
                                        style: const TextStyle(
                                          color: _text,
                                          fontSize: 13,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              )
                            else
                              OutlinedButton.icon(
                                onPressed: () => setState(() {
                                  _revealed = true;
                                  _solved++;
                                }),
                                icon: const Icon(Icons.visibility_rounded),
                                label: const Text('Odkryj odpowiedź'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: _accent,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: _next,
                        icon: const Icon(Icons.arrow_forward_rounded),
                        label: const Text('Następne pytanie'),
                        style: FilledButton.styleFrom(
                          backgroundColor: _accent,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const BottomMenu(),
            ],
          ),
        ),
      ),
    );
  }
}

class _BurzaQuestion {
  const _BurzaQuestion(this.prompt, this.answer, this.reading);

  final String prompt;
  final String answer;
  final String reading;
}

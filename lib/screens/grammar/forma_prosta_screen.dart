import 'package:flutter/material.dart';

import '../../data/app_settings.dart';
import '../../data/topic_lessons.dart';
import '../../models/lesson.dart';
import '../general/lesson_layout.dart';

const Color _accent = Color(0xFF8C5A2B);
const Color _text = Color(0xFF5C4632);
const Color _border = Color(0xFFE6CFA8);
const Color _purple = Color(0xFF7B1FA2);
const Color _green = Color(0xFF2E7D32);
const Color _orange = Color(0xFFEF6C00);
const Color _blue = Color(0xFF1E88E5);
const Color _red = Color(0xFFC62828);

enum _FormaProstaCategory { verbs, adjectives }

class FormaProstaCzasownikiScreen extends StatelessWidget {
  const FormaProstaCzasownikiScreen({super.key});

  @override
  Widget build(BuildContext context) => const _FormaProstaBody(
    lesson: formaProstaCzasownikiTopicLesson,
    lessonId: 'formaProstaCzasowniki',
    category: _FormaProstaCategory.verbs,
  );
}

class FormaProstaPrzymiotnikiScreen extends StatelessWidget {
  const FormaProstaPrzymiotnikiScreen({super.key});

  @override
  Widget build(BuildContext context) => const _FormaProstaBody(
    lesson: formaProstaPrzymiotnikiTopicLesson,
    lessonId: 'formaProstaPrzymiotniki',
    category: _FormaProstaCategory.adjectives,
  );
}

class _FormaProstaBody extends StatelessWidget {
  const _FormaProstaBody({
    required this.lesson,
    required this.lessonId,
    required this.category,
  });

  final Lesson lesson;
  final String lessonId;
  final _FormaProstaCategory category;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppSettings.instance,
      builder: (context, _) {
        final showRomaji = AppSettings.instance.showRomaji;
        return LessonLayout(
          lesson: lesson,
          lessonId: lessonId,
          lessonContent: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _Header(),
                const SizedBox(height: 14),
                if (category == _FormaProstaCategory.verbs)
                  _groupCard(
                    title: 'Forma prosta – czasowniki',
                    color: _green,
                    children: [
                      _card(
                        title: 'Czasownik teraźniejszość',
                        color: _green,
                        subtitle:
                            'Forma prosta czasownika to tzw. forma słownikowa – '
                            'podstawowa forma, bez です / ます.',
                        children: [
                          _groupLabel('Forma słownikowa', _green),
                          _tokens([
                            _token(
                              'かく',
                              _green,
                              note: showRomaji ? 'kaku – pisać' : null,
                            ),
                            _token(
                              'いく',
                              _green,
                              note: showRomaji ? 'iku – iść' : null,
                            ),
                            _token(
                              'たべる',
                              _green,
                              note: showRomaji ? 'taberu – jeść' : null,
                            ),
                            _token(
                              'のむ',
                              _green,
                              note: showRomaji ? 'nomu – pić' : null,
                            ),
                            _token(
                              'かう',
                              _green,
                              note: showRomaji ? 'kau – kupować' : null,
                            ),
                          ]),
                          const SizedBox(height: 6),
                          _example(
                            'あした、がっこうへ いく。',
                            'Jutro idę do szkoły.',
                            _green,
                          ),
                          _example(
                            'みせで りんごを かう。',
                            'W sklepie kupuję jabłka.',
                            _green,
                          ),
                          _divider(_green),
                          _groupLabel('です → だ', _orange),
                          _paragraph(
                            'W formie prostej zamiast です używamy だ (w czasie teraźniejszym).',
                          ),
                          const SizedBox(height: 6),
                          _example(
                            'A: きむらさんは どこ？',
                            'A: Gdzie jest pan Kimura?',
                            _orange,
                          ),
                          _example(
                            'B: じむしょだ（よ）。',
                            'B: W biurze (tak jest).',
                            _orange,
                          ),
                          _example(
                            'ねこは ベッドのした だ（よ）。',
                            'Kot jest pod łóżkiem.',
                            _orange,
                          ),
                          _divider(_green),
                          _groupLabel('あります / います → ある / いる', _blue),
                          _tokens([
                            _token(
                              'あります',
                              _blue,
                              note: showRomaji ? 'arimasu' : null,
                            ),
                            _token('→', _text, bold: false),
                            _token(
                              'ある',
                              _green,
                              note: showRomaji
                                  ? 'aru – być (o rzeczach)'
                                  : null,
                            ),
                          ]),
                          _tokens([
                            _token(
                              'います',
                              _blue,
                              note: showRomaji ? 'imasu' : null,
                            ),
                            _token('→', _text, bold: false),
                            _token(
                              'いる',
                              _green,
                              note: showRomaji ? 'iru – być (o żywych)' : null,
                            ),
                          ]),
                          const SizedBox(height: 6),
                          _example('いもうとが いる。', 'Mam młodszą siostrę.', _blue),
                          _example(
                            'あかいくるまがある。',
                            'Jest czerwony samochód.',
                            _blue,
                          ),
                        ],
                      ),
                      _card(
                        title: 'Czasownik przeczenie',
                        color: _purple,
                        subtitle:
                            'I-stopniowe: ucinamy る i dodajemy ない. '
                            'V-stopniowe: baza あ + ない.',
                        children: [
                          _groupLabel(
                            'Czasowniki I-stopniowe – る → ない',
                            _purple,
                          ),
                          _tokens([
                            _token(
                              'たべる',
                              _purple,
                              strikeSuffix: 'る',
                              note: showRomaji ? 'taberu' : null,
                            ),
                            _token('+', _text, bold: false),
                            _token('ない', _green),
                            _token('=', _text, bold: false),
                            _token(
                              'たべない',
                              _green,
                              note: showRomaji ? 'tabenai – nie je' : null,
                            ),
                          ]),
                          _tokens([
                            _token(
                              'みる → みない',
                              _purple,
                              note: showRomaji ? 'miru → minai' : null,
                            ),
                            _token(
                              'かりる → かりない',
                              _purple,
                              note: showRomaji ? 'kariru → karinai' : null,
                            ),
                            _token(
                              'おきる → おきない',
                              _purple,
                              note: showRomaji ? 'okiru → okinai' : null,
                            ),
                          ]),
                          _divider(_purple),
                          _groupLabel(
                            'Czasowniki V-stopniowe – baza あ + ない',
                            _orange,
                          ),
                          _tokens([
                            _token(
                              'いく',
                              _orange,
                              strikeSuffix: 'く',
                              note: showRomaji ? 'iku' : null,
                            ),
                            _token('→', _text, bold: false),
                            _token('いか', _orange),
                            _token('+', _text, bold: false),
                            _token('ない', _green),
                            _token('=', _text, bold: false),
                            _token(
                              'いかない',
                              _green,
                              note: showRomaji ? 'ikanai' : null,
                            ),
                          ]),
                          _tokens([
                            _token(
                              'のむ → のまない',
                              _orange,
                              note: showRomaji ? 'nomu → nomanai' : null,
                            ),
                            _token(
                              'もらう → もらわない',
                              _orange,
                              note: showRomaji ? 'morau → morawanai' : null,
                            ),
                          ]),
                          _tokens([
                            _token(
                              'はしる → はしらない',
                              _orange,
                              note: showRomaji ? 'hashiru → hashiranai' : null,
                            ),
                            _token(
                              'つくる → つくらない',
                              _orange,
                              note: showRomaji ? 'tsukuru → tsukuranai' : null,
                            ),
                          ]),
                          _divider(_purple),
                          _groupLabel('Nieregularne', _red),
                          _tokens([
                            _token(
                              'する → しない',
                              _red,
                              note: showRomaji ? 'suru → shinai' : null,
                            ),
                            _token(
                              'くる → こない',
                              _red,
                              note: showRomaji ? 'kuru → konai' : null,
                            ),
                          ]),
                        ],
                      ),
                      _card(
                        title: 'Czasownik czas przeszły',
                        color: _blue,
                        subtitle:
                            'Czas przeszły tworzymy od tych samych baz, '
                            'co formę て.',
                        children: [
                          _groupLabel('Czasowniki I-stopniowe', _purple),
                          _tokens([
                            _token(
                              'たべる',
                              _purple,
                              strikeSuffix: 'る',
                              note: showRomaji ? 'taberu' : null,
                            ),
                            _token('+', _text, bold: false),
                            _token('た', _green),
                            _token('→', _text, bold: false),
                            _token(
                              'たべた',
                              _green,
                              note: showRomaji ? 'tabeta – zjadł' : null,
                            ),
                          ]),
                          _example(
                            'きのう、あさごはんに サンドイッチを たべた。',
                            'Wczoraj na śniadanie zjadłem kanapkę.',
                            _purple,
                          ),
                          _divider(_blue),
                          _groupLabel(
                            'Czasowniki V-stopniowe – baza あ',
                            _orange,
                          ),
                          _paragraph(
                            'Budowane tak samo jak forma て, tylko '
                            'z bazą あ:',
                          ),
                          _ruleRow('って', 'った', 'つかう → つかった, まつ → まった', _purple),
                          _ruleRow('いて', 'いた', 'かく → かいた, さく → さいた', _green),
                          _ruleRow('んで', 'んだ', 'よむ → よんだ, よぶ → よんだ', _orange),
                          _ruleRow('いで', 'いだ', 'およぐ → およいだ, いそぐ → いそいだ', _blue),
                          _ruleRow('して', 'した', 'はなす → はなした, さす → さした', _red),
                          _divider(_blue),
                          _groupLabel('Nieregularne', _red),
                          _tokens([
                            _token(
                              'する → した',
                              _red,
                              note: showRomaji ? 'suru → shita' : null,
                            ),
                            _token(
                              'くる → きた',
                              _red,
                              note: showRomaji ? 'kuru → kita' : null,
                            ),
                            _token(
                              'いく → いった',
                              _red,
                              note: showRomaji ? 'iku → itta' : null,
                            ),
                          ]),
                        ],
                      ),
                      _card(
                        title: 'Czasownik przeszły przeczący',
                        color: _red,
                        subtitle:
                            'Czas przeszły przeczący w formie prostej '
                            'tworzymy przez zamianę ない → なかった.',
                        children: [
                          _groupLabel('Przykłady', _red),
                          _example('たべない → たべなかった', 'nie jadłem', _red),
                          _example('のまない → のまなかった', 'nie piłem', _red),
                          _example('いかない → いかなかった', 'nie poszedłem', _red),
                          _example('わからない → わからなかった', 'nie rozumiałem', _red),
                          _example('こない → こなかった', 'nie przyszedłem', _red),
                          _divider(_red),
                          _groupLabel('Schemat', _accent),
                          _example('～ない', 'teraźniejszy przeczący', _purple),
                          _example('～なかった', 'przeszły przeczący', _red),
                          _divider(_red),
                          _groupLabel('Zapamiętaj', _accent),
                          _remember(const ['ない → なかった'], _red),
                        ],
                      ),
                    ],
                  ),
                if (category == _FormaProstaCategory.adjectives) ...[
                  const SizedBox(height: 14),
                  _groupCard(
                    title: 'Forma prosta – przymiotniki',
                    color: _purple,
                    children: [
                      _card(
                        title: 'Przymiotnik twierdzenie',
                        color: _green,
                        children: [
                          _groupLabel('い-przymiotniki', _purple),
                          _paragraph(
                            'Forma prosta い-przymiotnika to również '
                            'forma słownikowa. Nic się nie zmienia – tylko '
                            'nie dodajemy です.',
                          ),
                          _tokens([
                            _token(
                              'いそがしい',
                              _purple,
                              note: showRomaji ? 'isogashii – zajęty' : null,
                            ),
                            _token(
                              'おいしい',
                              _purple,
                              note: showRomaji ? 'oishii – pyszny' : null,
                            ),
                            _token(
                              'さみしい',
                              _purple,
                              note: showRomaji ? 'samishii – samotny' : null,
                            ),
                          ]),
                          const SizedBox(height: 6),
                          _example(
                            'きょうは いそがしい（よ）。',
                            'Dziś jestem zajęty.',
                            _purple,
                          ),
                          _example(
                            'このケーキは おいしい（ね）！',
                            'To ciasto jest pyszne!',
                            _purple,
                          ),
                          _divider(_purple),
                          _groupLabel('～ね i ～よ', _accent),
                          _paragraph(
                            '～ね – wyrażamy opinię, z którą zakładamy, '
                            'że rozmówca może się zgodzić. Szukamy '
                            'potwierdzenia lub wspólnego odczucia.',
                          ),
                          _example(
                            'このケーキは おいしいね。',
                            'To ciasto jest pyszne, prawda?',
                            _purple,
                          ),
                          _paragraph(
                            '～よ – przekazujemy rozmówcy informację, '
                            'podkreślamy ją lub chcemy, żeby ją zauważył.',
                          ),
                          _example(
                            'このケーキは おいしいよ。',
                            'To ciasto jest pyszne! '
                                '(Mówię ci / powinieneś spróbować).',
                            _purple,
                          ),
                          _paragraph(
                            'Najprościej zapamiętać: ね – „prawda?”, '
                            '„co nie?”, „zgadzasz się?”; よ – „mówię ci”, '
                            '„wiedz, że…”, „uwierz mi”.',
                          ),
                          _divider(_green),
                          _groupLabel('な-przymiotniki – です → だ', _orange),
                          _paragraph(
                            'W czasie teraźniejszym zamieniamy です na だ. '
                            'Do な-przymiotników dodajemy だ zamiast です.',
                          ),
                          _tokens([
                            _token(
                              'きれいな → きれいだ',
                              _orange,
                              note: showRomaji ? 'kirei na → kirei da' : null,
                            ),
                            _token(
                              'しずかな → しずかだ',
                              _orange,
                              note: showRomaji
                                  ? 'shizuka na → shizuka da'
                                  : null,
                            ),
                          ]),
                          const SizedBox(height: 6),
                          _example(
                            'このえは きれいだ。',
                            'Ten obraz jest piękny.',
                            _orange,
                          ),
                          _example(
                            'トルンは しずかだ。',
                            'Toruń jest spokojny.',
                            _orange,
                          ),
                        ],
                      ),
                      _card(
                        title: 'Przymiotnik przeczenie',
                        color: _purple,
                        children: [
                          _groupLabel('Przymiotniki い – い → くない', _purple),
                          _tokens([
                            _token(
                              'たかい',
                              _purple,
                              strikeSuffix: 'い',
                              note: showRomaji
                                  ? 'takai – drogi / wysoki'
                                  : null,
                            ),
                            _token('→', _text, bold: false),
                            _token(
                              'たかくない',
                              _green,
                              note: showRomaji
                                  ? 'takakunai – nie jest drogi'
                                  : null,
                            ),
                          ]),
                          _example('たかい', 'jest drogi', _purple),
                          _example('たかくない', 'nie jest drogi', _green),
                          _divider(_purple),
                          _groupLabel('Przymiotniki な – だ → じゃない', _orange),
                          _tokens([
                            _token(
                              'しずかだ',
                              _orange,
                              note: showRomaji
                                  ? 'shizuka da – jest cicho'
                                  : null,
                            ),
                            _token('→', _text, bold: false),
                            _token(
                              'しずかじゃない',
                              _green,
                              note: showRomaji ? 'shizuka ja nai' : null,
                            ),
                          ]),
                          _example('しずかだ', 'jest cicho', _orange),
                          _example('しずかじゃない', 'nie jest cicho', _green),
                          _divider(_purple),
                          _groupLabel('Podsumowanie', _accent),
                          _summaryTable(
                            color: _purple,
                            headers: const [
                              'Rodzaj',
                              'Twierdzenie',
                              'Przeczenie',
                            ],
                            rows: const [
                              _SummaryRow('い', 'たかい', 'たかくない'),
                              _SummaryRow('な', 'しずかだ', 'しずかじゃない'),
                            ],
                          ),
                          const SizedBox(height: 10),
                          _groupLabel('Zapamiętaj', _accent),
                          _remember(const ['い → くない', 'な → じゃない'], _purple),
                        ],
                      ),
                      _card(
                        title: 'Przymiotnik przeszły',
                        color: _orange,
                        children: [
                          _groupLabel('Przymiotniki い', _purple),
                          _paragraph(
                            'Końcówkę い zamieniamy na かった '
                            '(twierdzenie) lub くなかった (przeczenie).',
                          ),
                          _tokens([
                            _token(
                              'たかい',
                              _purple,
                              strikeSuffix: 'い',
                              note: showRomaji ? 'takai' : null,
                            ),
                            _token('→', _text, bold: false),
                            _token(
                              'たかかった',
                              _green,
                              note: showRomaji ? 'takakatta – był drogi' : null,
                            ),
                          ]),
                          _example('(+) たかかった', 'był drogi', _green),
                          _example('(−) たかくなかった', 'nie był drogi', _red),
                          _divider(_orange),
                          _groupLabel('Przymiotniki な', _orange),
                          _paragraph(
                            'Dodajemy だった w twierdzeniu '
                            'i じゃなかった w przeczeniu.',
                          ),
                          _example('(+) しずかだった', 'było cicho', _green),
                          _example('(−) しずかじゃなかった', 'nie było cicho', _red),
                          _divider(_orange),
                          _groupLabel('Podsumowanie', _accent),
                          _summaryTable(
                            color: _orange,
                            headers: const [
                              'Rodzaj',
                              'Twierdzenie (przeszłość)',
                              'Przeczenie (przeszłość)',
                            ],
                            rows: const [
                              _SummaryRow('い', 'たかかった', 'たかくなかった'),
                              _SummaryRow('な', 'しずかだった', 'しずかじゃなかった'),
                            ],
                          ),
                          const SizedBox(height: 10),
                          _groupLabel('Zapamiętaj', _accent),
                          _remember(const [
                            'い → かった',
                            'い → くなかった',
                            'な → だった',
                            'な → じゃなかった',
                          ], _orange),
                          const SizedBox(height: 10),
                          _note(
                            'だった to forma przeszła だ, czyli odpowiednika '
                            'です w formie prostej. Dlatego w czasie przeszłym '
                            'używamy だった zamiast だ.',
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _groupCard({
    required String title,
    required Color color,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 6,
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
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _card({
    required String title,
    required Color color,
    String? subtitle,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 5,
                height: 26,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: _accent,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(
                color: _text.withValues(alpha: 0.75),
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ],
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _groupLabel(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 13.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _paragraph(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          color: _text.withValues(alpha: 0.8),
          fontSize: 13,
          height: 1.45,
        ),
      ),
    );
  }

  Widget _divider(Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Container(height: 1, color: color.withValues(alpha: 0.2)),
    );
  }

  Widget _tokens(List<_Token> tokens) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Wrap(
        alignment: WrapAlignment.start,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 10,
        runSpacing: 8,
        children: [
          for (final token in tokens)
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text.rich(
                  TextSpan(
                    style: TextStyle(
                      color: token.color,
                      fontSize: 17,
                      fontWeight: token.bold
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                    children: _tokenSpans(token),
                  ),
                ),
                if (token.note != null)
                  Text(
                    token.note!,
                    style: TextStyle(
                      color: _text.withValues(alpha: 0.6),
                      fontSize: 10.5,
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  List<TextSpan> _tokenSpans(_Token token) {
    final strike = token.strikeSuffix;
    if (strike == null || strike.isEmpty || !token.text.endsWith(strike)) {
      return [TextSpan(text: token.text)];
    }

    final head = token.text.substring(0, token.text.length - strike.length);
    return [
      TextSpan(text: head),
      TextSpan(
        text: strike,
        style: const TextStyle(
          color: _red,
          decoration: TextDecoration.lineThrough,
          decorationThickness: 2.2,
        ),
      ),
    ];
  }

  Widget _example(String japanese, String polish, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  japanese,
                  style: TextStyle(
                    color: color,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  polish,
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.75),
                    fontSize: 12.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _ruleRow(String from, String to, String examples, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 68,
            padding: const EdgeInsets.symmetric(vertical: 5),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: color.withValues(alpha: 0.35)),
            ),
            child: Text(
              from,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_forward_rounded, size: 16, color: _text),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '→  $to',
                  style: TextStyle(
                    color: color,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  examples,
                  style: TextStyle(
                    color: _text.withValues(alpha: 0.7),
                    fontSize: 12,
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

  Widget _summaryTable({
    required Color color,
    required List<String> headers,
    required List<_SummaryRow> rows,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(0.9),
          1: FlexColumnWidth(2.4),
          2: FlexColumnWidth(2.8),
        },
        children: [
          TableRow(
            decoration: BoxDecoration(color: color.withValues(alpha: 0.12)),
            children: [
              _tableCell(headers[0], color: color, bold: true),
              _tableCell(headers[1], color: color, bold: true),
              _tableCell(headers[2], color: color, bold: true),
            ],
          ),
          for (final row in rows)
            TableRow(
              children: [
                _tableCell(row.first, color: color, bold: true),
                _tableCell(row.second),
                _tableCell(row.third),
              ],
            ),
        ],
      ),
    );
  }

  Widget _tableCell(String value, {Color? color, bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      child: Text(
        value,
        style: TextStyle(
          color: color ?? _text,
          fontSize: 13,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }

  Widget _remember(List<String> items, Color color) {
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        for (final item in items)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: color.withValues(alpha: 0.35)),
            ),
            child: Text(
              item,
              style: TextStyle(
                color: color,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }

  Widget _note(String text) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _accent.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: _text.withValues(alpha: 0.8),
          fontSize: 12.5,
          height: 1.45,
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Forma prosta',
          style: TextStyle(
            color: _accent,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 6),
        Text(
          'Forma słownikowa czasowników i przymiotników – bez です / ます.',
          style: TextStyle(color: _text, fontSize: 14, height: 1.4),
        ),
      ],
    );
  }
}

class _Token {
  const _Token(
    this.text,
    this.color, {
    this.note,
    this.strikeSuffix,
    this.bold = true,
  });

  final String text;
  final Color color;
  final String? note;
  final String? strikeSuffix;
  final bool bold;
}

_Token _token(
  String text,
  Color color, {
  String? note,
  String? strikeSuffix,
  bool bold = true,
}) => _Token(text, color, note: note, strikeSuffix: strikeSuffix, bold: bold);

class _SummaryRow {
  const _SummaryRow(this.first, this.second, this.third);

  final String first;
  final String second;
  final String third;
}

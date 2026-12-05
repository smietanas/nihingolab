import 'package:flutter/material.dart';

import '../models/lesson.dart';

const Lesson particlesLesson = Lesson(
  title: 'Partykuły',
  description:
      'Partykuły to nieodmienne części mowy, które łączą się z rzeczownikami, '
      'czasownikami i przymiotnikami, nadając im funkcję w zdaniu. Partykuła '
      'zawsze stoi po wyrazie, którego dotyczy, i nie tłumaczy się jej '
      'dosłownie – decyduje o roli wyrazu w zdaniu.\n\n'
      'Podstawowe partykuły: は の も に で と が へ から を\n\n'
      'Rozwiń poniższe pozycje, aby zobaczyć szczegóły i przykłady.',
  sections: [
    LessonSection(
      icon: Icons.flag_rounded,
      title: 'は (wa)',
      shortDescription: 'Temat zdania – raz w zdaniu',
      longDescription: 'Partykuła tematu i podmiotu zdania.',
      particleDetails: [
        ParticleTextDetail(
          'Partykuła tematu i podmiotu zdania. Tematem zdania jest to, '
          'o czym mówi zdanie. Występuje tylko raz w zdaniu.',
        ),
        ParticleSubtitleDetail('Tematem jest „ja”:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'わたしは　がくせいです。',
            translation: 'Jestem studentem.',
          ),
          ParticleExample(
            japanese: 'わたしは　せんせいです。',
            translation: 'Jestem nauczycielem.',
          ),
        ]),
        ParticleSubtitleDetail('Tematem jest inna osoba:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'やまださんは　にほんじんです。',
            translation: 'Pan Yamada jest Japończykiem.',
          ),
        ]),
      ],
    ),
    LessonSection(
      icon: Icons.link_rounded,
      title: 'の (no)',
      shortDescription: 'Przynależność i posiadanie',
      longDescription: 'Partykuła przynależności i posiadania.',
      particleDetails: [
        ParticleTextDetail('Partykuła przynależności i posiadania.'),
        ParticleSubtitleDetail('Kto/co przynależy do czego:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'とうきょうだいがくの　せんせい',
            translation: 'Nauczyciel Uniwersytetu Tokijskiego.',
          ),
          ParticleExample(
            japanese: 'AMC の　しゃいん',
            translation: 'Pracownik AMC.',
          ),
        ]),
        ParticleSubtitleDetail('Wyjaśnia, o czym jest coś:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'これは　コンピューターの　ほんです。',
            translation: 'To jest książka o komputerach.',
          ),
        ]),
        ParticleSubtitleDetail('Kto co posiada:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'これは　わたしの　ほんです。',
            translation: 'To jest moja książka.',
          ),
          ParticleExample(
            japanese: 'これは　あいこさんの　ほんです。',
            translation: 'To jest książka Aiko.',
          ),
        ]),
      ],
    ),
    LessonSection(
      icon: Icons.add_circle_outline_rounded,
      title: 'も (mo)',
      shortDescription: '„też”, „także”',
      longDescription: 'Partykuła „też / także”.',
      particleDetails: [
        ParticleTextDetail('Partykuła „też / także”.'),
        ParticleSubtitleDetail('To samo dotyczy innej osoby:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'おとうさんは　にほんじんです。\nおかあさんも　にほんじんです。',
            translation: 'Ojciec jest Japończykiem.\nMatka też jest Japonką.',
          ),
          ParticleExample(
            japanese: 'わたしも　いきます。',
            translation: 'Ja też idę.',
          ),
        ]),
      ],
    ),
    LessonSection(
      icon: Icons.near_me_rounded,
      title: 'に (ni)',
      shortDescription: 'Czas i kierunek',
      longDescription: 'Partykuła czasu i kierunku.',
      particleDetails: [
        ParticleTextDetail('Partykuła czasu i kierunku.'),
        ParticleSubtitleDetail('Czas – po konkretnej godzinie:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'しちじに　あさごはんを　たべます。',
            translation: 'Jem śniadanie o 7:00.',
          ),
          ParticleExample(
            japanese: 'しちじに　おきます。',
            translation: 'Wstaję o siódmej.',
          ),
        ]),
        ParticleSubtitleDetail(
          'Kierunek – dokąd? Przed czasownikami ruchu (np. 行きます):',
        ),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'としょかんに　いきます。',
            translation: 'Idę do biblioteki.',
          ),
          ParticleExample(
            japanese: 'がっこうに　いきます。',
            translation: 'Idę do szkoły.',
          ),
        ]),
      ],
      connectionsTitle: 'に połączenia',
      connectionGroups: [
        ConnectionGroup(
          title: 'Dawanie, otrzymywanie i pożyczanie',
          rows: [
            ConnectionRow('あげる', 'ageru', 'dawać komuś'),
            ConnectionRow('くれる', 'kureru', 'dawać mi / nam'),
            ConnectionRow('もらう', 'morau', 'otrzymywać'),
            ConnectionRow('かす', 'kasu', 'pożyczać komuś'),
            ConnectionRow('かりる', 'kariru', 'pożyczać od kogoś'),
            ConnectionRow('かえす', 'kaesu', 'oddawać komuś'),
            ConnectionRow('おしえる', 'oshieru', 'uczyć kogoś'),
            ConnectionRow('みせる', 'miseru', 'pokazywać komuś'),
            ConnectionRow('わたす', 'watasu', 'przekazywać komuś'),
            ConnectionRow('おくる', 'okuru', 'wysyłać komuś'),
          ],
        ),
        ConnectionGroup(
          title: 'Kierunek i cel',
          rows: [
            ConnectionRow('いく', 'iku', 'iść do'),
            ConnectionRow('くる', 'kuru', 'przychodzić do'),
            ConnectionRow('かえる', 'kaeru', 'wracać do'),
            ConnectionRow('はいる', 'hairu', 'wchodzić do'),
            ConnectionRow('つく', 'tsuku', 'docierać do'),
            ConnectionRow('のる', 'noru', 'wsiadać do'),
            ConnectionRow('あう', 'au', 'spotykać się z'),
            ConnectionRow('あつまる', 'atsumaru', 'zbierać się'),
            ConnectionRow('さんかする', 'sanka suru', 'uczestniczyć w'),
          ],
        ),
        ConnectionGroup(
          title: 'Inne działania',
          rows: [
            ConnectionRow('でんわする', 'denwa suru', 'dzwonić do'),
            ConnectionRow('しつもんする', 'shitsumon suru', 'zadawać pytanie'),
            ConnectionRow('そうだんする', 'soudan suru', 'konsultować się'),
            ConnectionRow('たのむ', 'tanomu', 'prosić kogoś'),
            ConnectionRow('なれる', 'nareru', 'przyzwyczajać się'),
            ConnectionRow('なる', 'naru', 'stawać się'),
            ConnectionRow('さわる', 'sawaru', 'dotykać'),
            ConnectionRow('きをつける', 'ki o tsukeru', 'uważać na'),
          ],
        ),
        ConnectionGroup(
          title: 'Konstrukcje gramatyczne',
          rows: [
            ConnectionRow('～になります', '～ni narimasu', 'stawać się'),
            ConnectionRow('～にいきます', '～ni ikimasu', 'iść, żeby coś zrobić'),
            ConnectionRow('～にきます', '～ni kimasu', 'przychodzić, żeby coś zrobić'),
            ConnectionRow('～にいます', '～ni imasu', 'znajdować się (żywe istoty)'),
            ConnectionRow('～にあります', '～ni arimasu', 'znajdować się (rzeczy)'),
            ConnectionRow('～にすんでいます', '～ni sunde imasu', 'mieszkać w'),
            ConnectionRow('～にのります', '～ni norimasu', 'wsiadać do'),
            ConnectionRow('～にあいます', '～ni aimasu', 'spotykać się z'),
            ConnectionRow(
              '～にきょうみがあります',
              '～ni kyoumi ga arimasu',
              'interesować się czymś',
            ),
          ],
        ),
      ],
    ),
    LessonSection(
      icon: Icons.place_rounded,
      title: 'で (de)',
      shortDescription: 'Pojazd, miejsce, narzędzie',
      longDescription: 'Partykuła pojazdu, miejsca i przedmiotu.',
      particleDetails: [
        ParticleTextDetail('Partykuła pojazdu, miejsca i przedmiotu.'),
        ParticleSubtitleDetail('Poruszamy się za pomocą pojazdu:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'バスで　いきます。',
            translation: 'Jadę autobusem.',
          ),
          ParticleExample(
            japanese: 'わたしは　でんしゃで　ならに　いきます。',
            translation: 'Jadę pociągiem do Nary.',
          ),
        ]),
        ParticleSubtitleDetail('Czynność wykonywana w jakimś miejscu:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'がっこうで　ほんを　よみます。',
            translation: 'Czytam książkę w szkole.',
          ),
          ParticleExample(
            japanese: 'へやで　ゲームを　します。',
            translation: 'Gram w gry w pokoju.',
          ),
        ]),
        ParticleSubtitleDetail('Czynność za pomocą jakiejś rzeczy:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'はしで　すしを　たべます。',
            translation: 'Jem sushi pałeczkami.',
          ),
        ]),
      ],
    ),
    LessonSection(
      icon: Icons.people_alt_rounded,
      title: 'と (to)',
      shortDescription: 'Towarzystwo, „i”',
      longDescription: 'Partykuła towarzystwa; może też znaczyć „i”.',
      particleDetails: [
        ParticleTextDetail(
          'Partykuła towarzystwa; może też znaczyć „i”.',
        ),
        ParticleSubtitleDetail('„i”:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'たまごと　パンを　たべました。',
            translation: 'Zjadłem jajko i chleb.',
          ),
          ParticleExample(
            japanese: 'りんごと　バナナが　すきです。',
            translation: 'Lubię jabłka i banany.',
          ),
        ]),
        ParticleSubtitleDetail('Czynność z kimś:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'かぞくと　にほんへ　きました。',
            translation: 'Przyjechałam do Japonii razem z rodziną.',
          ),
          ParticleExample(
            japanese: 'ねこと　いえに　います。',
            translation: 'Jestem w domu z kotem.',
          ),
        ]),
      ],
    ),
    LessonSection(
      icon: Icons.person_rounded,
      title: 'が (ga)',
      shortDescription: 'Podmiot zdania – wykonawca czynności',
      longDescription: 'Oznacza podmiot zdania – wykonawcę czynności.',
      particleDetails: [
        ParticleTextDetail(
          'Oznacza podmiot zdania – wykonawcę czynności. '
          'Podmiotem może być też to, co lubimy lub rozumiemy.',
        ),
        ParticleSubtitleDetail('Podmiot zdania:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'ねこが　います。',
            translation: 'Jest kot.',
          ),
          ParticleExample(
            japanese: 'わたしは　コーヒーが　すきです。',
            translation: 'Lubię kawę.',
          ),
        ]),
        ParticleSubtitleDetail('Z czasownikami i przymiotnikami:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'にほんごが　わかります。',
            translation: 'Rozumiem japoński.',
          ),
        ]),
      ],
      connectionsTitle: 'が połączenia',
      connectionGroups: [
        ConnectionGroup(
          title: 'Czasowniki i wyrażenia',
          rows: [
            ConnectionRow('すき', 'suki', 'lubić'),
            ConnectionRow('きらい', 'kirai', 'nie lubić'),
            ConnectionRow('だいすき', 'daisuki', 'bardzo lubić'),
            ConnectionRow('だいきらい', 'daikirai', 'bardzo nie lubić'),
            ConnectionRow('じょうず', 'jouzu', 'być dobrym w czymś'),
            ConnectionRow('へた', 'heta', 'być słabym w czymś'),
            ConnectionRow('とくい', 'tokui', 'być dobrym w czymś'),
            ConnectionRow('にがて', 'nigate', 'nie radzić sobie z czymś'),
            ConnectionRow('ほしい', 'hoshii', 'chcieć czegoś'),
            ConnectionRow('わかる', 'wakaru', 'rozumieć'),
            ConnectionRow('できる', 'dekiru', 'potrafić'),
            ConnectionRow('みえる', 'mieru', 'być widocznym'),
            ConnectionRow('きこえる', 'kikoeru', 'być słyszalnym'),
            ConnectionRow('いる', 'iru', 'potrzebować'),
          ],
        ),
        ConnectionGroup(
          title: 'Odczucia i stany',
          rows: [
            ConnectionRow('いたい', 'itai', 'boleć'),
            ConnectionRow('さむい', 'samui', 'być zimno'),
            ConnectionRow('あつい', 'atsui', 'być gorąco'),
            ConnectionRow('こわい', 'kowai', 'bać się'),
            ConnectionRow('たのしい', 'tanoshii', 'być przyjemnym'),
            ConnectionRow('かなしい', 'kanashii', 'być smutnym'),
            ConnectionRow('うれしい', 'ureshii', 'być szczęśliwym'),
          ],
        ),
      ],
    ),
    LessonSection(
      icon: Icons.arrow_forward_rounded,
      title: 'へ (e)',
      shortDescription: 'Kierunek ruchu',
      longDescription: 'Partykuła へ (czytana e) wskazuje kierunek ruchu.',
      particleDetails: [
        ParticleTextDetail(
          'Partykuła へ (czytana e) wskazuje kierunek, w którym się '
          'poruszamy. W wielu zdaniach można jej użyć wymiennie z に.',
        ),
        ParticleSubtitleDetail('Kierunek ruchu:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'にほんへ　いきます。',
            translation: 'Jadę do Japonii.',
          ),
          ParticleExample(
            japanese: 'がっこうへ　いきます。',
            translation: 'Idę do szkoły.',
          ),
        ]),
      ],
    ),
    LessonSection(
      icon: Icons.north_east_rounded,
      title: 'から (kara)',
      shortDescription: '„od” i „ponieważ”',
      longDescription: 'Partykuła „od” oraz „ponieważ”.',
      particleDetails: [
        ParticleTextDetail('Partykuła „od” oraz „ponieważ”.'),
        ParticleSubtitleDetail('Od – godzina, miejsce:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'ここから　いきます。',
            translation: 'Idziemy stąd.',
          ),
          ParticleExample(
            japanese: '９じから　はたらきます。',
            translation: 'Pracuję od dziewiątej.',
          ),
        ]),
        ParticleSubtitleDetail('Ponieważ – wyjaśnienie:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'じかんが　ありませんから、しんぶんを\nよみません。',
            translation: 'Ponieważ nie mam czasu, nie czytam gazety.',
          ),
        ]),
      ],
    ),
    LessonSection(
      icon: Icons.gps_fixed_rounded,
      title: 'を (o)',
      shortDescription: 'Dopełnienie w zdaniu',
      longDescription: 'Partykuła dopełnienia w zdaniu.',
      particleDetails: [
        ParticleTextDetail(
          'Partykuła dopełnienia w zdaniu – odpowiada na pytanie „co?”.',
        ),
        ParticleSubtitleDetail('Dopełnienie – odpowiada na pytanie „co?”:'),
        ParticleExamplesDetail([
          ParticleExample(
            japanese: 'わたしは　ひるごはんを　たべました。',
            translation: 'Zjadłem obiad.',
          ),
          ParticleExample(
            japanese: 'わたしは　おちゃを　のみます。',
            translation: 'Piję herbatę.',
          ),
        ]),
      ],
    ),
  ],
  questions: [
    LessonQuestion(
      prompt: 'Jaka partykuła jest partykułą tematu?',
      answer: 'は',
      alternatives: ['wa', 'ha'],
    ),
    LessonQuestion(
      prompt: 'Która partykuła oznacza dopełnienie bliższe? Podaj romaji.',
      answer: 'o',
      alternatives: ['を'],
    ),
    LessonQuestion(
      prompt: 'Co oznacza partykuła も?',
      answer: 'tez',
      alternatives: ['takze', 'również', 'rowniez'],
    ),
    LessonQuestion(
      prompt: 'Która partykuła wskazuje miejsce akcji? Podaj romaji.',
      answer: 'de',
      alternatives: ['で'],
    ),
    LessonQuestion(
      prompt: 'Co oznacza partykuła と?',
      answer: 'i',
      alternatives: ['z', 'oraz'],
    ),
  ],
);

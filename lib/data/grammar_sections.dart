import 'package:flutter/material.dart';

class GrammarTopic {
  const GrammarTopic({
    required this.label,
    required this.icon,
    this.description,
  });

  final String label;
  final IconData icon;
  final String? description;
}

class GrammarSection {
  const GrammarSection({
    required this.title,
    required this.icon,
    required this.topics,
  });

  final String title;
  final IconData icon;
  final List<GrammarTopic> topics;
}

const List<GrammarSection> grammarSections = [
  GrammarSection(
    title: 'Podstawowe konstrukcje i wyrażanie preferencji',
    icon: Icons.category_rounded,
    topics: [
      GrammarTopic(
        label: 'Nominalizacja こと・の + が すき・じょうず',
        icon: Icons.rule_rounded,
      ),
      GrammarTopic(
        label: 'Dawanie, otrzymywanie, pożyczanie i uczenie',
        icon: Icons.handshake_rounded,
      ),

      GrammarTopic(
        label: 'Położenie względem czegoś',
        icon: Icons.place_rounded,
      ),
      GrammarTopic(
        label: 'Od… do… – から / まで',
        icon: Icons.swap_horiz_rounded,
      ),
    ],
  ),
  GrammarSection(
    title: 'Chęci i propozycje',
    icon: Icons.favorite_rounded,
    topics: [
      GrammarTopic(
        label: 'Chęć zrobienia\n～たい',
        icon: Icons.favorite_border_rounded,
      ),
      GrammarTopic(
        label: 'Chęć posiadania\nほしい',
        icon: Icons.shopping_bag_rounded,
      ),
      GrammarTopic(
        label: 'Zachęta\n～ましょう',
        icon: Icons.groups_rounded,
      ),
      GrammarTopic(
        label: 'Propozycja\n～ませんか',
        icon: Icons.mail_outline_rounded,
      ),
    ],
  ),
  GrammarSection(
    title: 'Przymiotniki i porównywanie',
    icon: Icons.compare_arrows_rounded,
    topics: [
      GrammarTopic(
        label: 'Łączenie przymiotników – ～くて、～で',
        icon: Icons.merge_rounded,
      ),
      GrammarTopic(
        label: 'Komentowanie wyglądu',
        icon: Icons.visibility_rounded,
      ),
      GrammarTopic(
        label: 'Stopniowanie – いちばん',
        icon: Icons.emoji_events_rounded,
      ),
      GrammarTopic(
        label: 'Porównywanie より・ほうが',
        icon: Icons.compare_arrows_rounded,
      ),
      GrammarTopic(
        label: '～なります – stawać się',
        icon: Icons.change_circle_outlined,
        description:
            '～なります oznacza „stawać się…”, „robić się…”.\n\n'
            'い-przymiotniki:\n'
            'さむい → さむ(い przekreślone) + く なります → さむく なります '
            '(staje się zimno / robi się zimno)\n\n'
            'な-przymiotniki:\n'
            'ひまな → ひまな + に なります → ひまに なります '
            '(robi się więcej wolnego czasu)\n\n'
            'rzeczowniki:\n'
            '25歳 → 25歳 + に なります → 25歳に なります '
            '(staje się 25-latkiem)\n\n'
            'Przykłady:\n'
            '１）くらくなりました。\n'
            '２）強くなりました。\n'
            '３）ねむくなりました。\n'
            '４）きれいになりました。\n'
            '５）上手になりました。\n'
            '６）部長（ぶちょう）manager\n'
            '部長になりました。',
      ),
    ],
  ),
  GrammarSection(
    title: 'Czas i kolejność czynności',
    icon: Icons.schedule_rounded,
    topics: [
      GrammarTopic(label: '～まえに – przed', icon: Icons.history_rounded),
      GrammarTopic(label: '～とき – kiedy', icon: Icons.access_time_rounded),
      GrammarTopic(label: 'Sposób robienia – ～かた', icon: Icons.build_rounded),
    ],
  ),
  GrammarSection(
    title: 'Doświadczenie',
    icon: Icons.history_rounded,
    topics: [
      GrammarTopic(
        label: 'Doświadczenie – ～たことがあります',
        icon: Icons.history_rounded,
      ),
    ],
  ),
  GrammarSection(
    title: 'Forma prosta',
    icon: Icons.rule_rounded,
    topics: [
      GrammarTopic(
        label: 'Czasowniki',
        icon: Icons.directions_run_rounded,
      ),
      GrammarTopic(
        label: 'Przymiotniki',
        icon: Icons.palette_rounded,
      ),
    ],
  ),
  GrammarSection(
    title: 'Forma て',
    icon: Icons.link_rounded,
    topics: [
      GrammarTopic(
        label: 'Forma łączna ～て',
        icon: Icons.merge_rounded,
        description:
            'Czasowniki I-stopniowe: 〜える、〜いる\n'
            'たべる → たべる + て ➞ たべて\n\n'
            'Czasowniki V-stopniowe – w zależności od końcówki:\n\n'
            'FORMA PROSTA – czasowniki zakończone na:\n'
            '– TSU / – RU / – U → TTE (って)\n'
            'つくる → つくって, まつ → まって, つかう → つかって\n\n'
            '– KU → ITE (いて)\n'
            'かく → かいて, さく → さいて\n\n'
            '– BU / – MU / – NU → NDE (んで)\n'
            'よぶ → よんで, よむ → よんで, しぬ → しんで\n\n'
            '– GU → IDE (いで)\n'
            'およぐ → およいで, いそぐ → いそいで\n\n'
            '– SU → SHITE (して)\n'
            'はなす → はなして, さす → さして\n\n'
            'NIEREGULARNE:\n'
            'する → して (robić)\n'
            'くる → きて (przyjść, przybyć)\n'
            'いく → いって (iść, jechać)',
      ),
      GrammarTopic(
        label: 'Forma て – łączenie czynności',
        icon: Icons.link_rounded,
      ),
      GrammarTopic(
        label: 'Czynność ciągła – ～ています',
        icon: Icons.autorenew_rounded,
      ),
      GrammarTopic(
        label: 'Opisywanie stanu',
        icon: Icons.visibility_rounded,
      ),
      GrammarTopic(
        label: 'Mieć coś – をもっています',
        icon: Icons.inventory_2_rounded,
      ),
      GrammarTopic(
        label: 'Można – ～てもいいです',
        icon: Icons.check_circle_outline_rounded,
      ),
      GrammarTopic(
        label: 'Nie można – ～てはいけません',
        icon: Icons.block_rounded,
      ),
      GrammarTopic(
        label: 'Prośba „nie rób” – ～ないでください',
        icon: Icons.do_not_disturb_rounded,
      ),
      GrammarTopic(
        label: 'Prośba – ～てください',
        icon: Icons.pan_tool_rounded,
      ),
      GrammarTopic(
        label: 'Zaraz po – ～てから',
        icon: Icons.arrow_forward_rounded,
      ),
    ],
  ),
  GrammarSection(
    title: 'Forma ない i obowiązki',
    icon: Icons.block_rounded,
    topics: [
      GrammarTopic(
        label: 'Forma przecząca – ～ない',
        icon: Icons.remove_circle_outline_rounded,
      ),
      GrammarTopic(
        label: 'Musieć – ～なければなりません',
        icon: Icons.assignment_turned_in_rounded,
      ),
      GrammarTopic(
        label: 'Nie trzeba – ～なくてもいいです',
        icon: Icons.free_cancellation_rounded,
      ),
    ],
  ),
  GrammarSection(
    title: 'Opisywanie kilku czynności',
    icon: Icons.repeat_rounded,
    topics: [
      GrammarTopic(
        label: 'Wiele czynności – ～たり、～たりする',
        icon: Icons.repeat_rounded,
      ),
    ],
  ),
];

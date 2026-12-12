import 'package:flutter/material.dart';

import 'general_topics.dart';
import 'grammar_sections.dart';
import 'number_topics.dart';

class LessonInfo {
  const LessonInfo({
    required this.id,
    required this.title,
    required this.icon,
  });

  final String id;
  final String title;
  final IconData icon;
}

const List<LessonInfo> _coreLessons = [
  LessonInfo(id: 'particles', title: 'Partykuły', icon: Icons.link_rounded),
  LessonInfo(
    id: 'verbs',
    title: 'Czasowniki',
    icon: Icons.directions_run_rounded,
  ),
  LessonInfo(
    id: 'adjectives',
    title: 'Przymiotniki',
    icon: Icons.palette_rounded,
  ),
  LessonInfo(
    id: 'tatari',
    title: 'Wiele czynności',
    icon: Icons.repeat_rounded,
  ),
  LessonInfo(
    id: 'doswiadczenie',
    title: 'Doświadczenie',
    icon: Icons.history_rounded,
  ),
  LessonInfo(
    id: 'forma_te',
    title: 'Forma łączna ～て',
    icon: Icons.link_rounded,
  ),
  LessonInfo(
    id: 'komentowanie',
    title: 'Komentowanie',
    icon: Icons.visibility_rounded,
  ),
  LessonInfo(
    id: 'imasuArimasu',
    title: 'います / あります',
    icon: Icons.pets_rounded,
  ),
  LessonInfo(
    id: 'nai',
    title: 'Forma przecząca – ～ない',
    icon: Icons.remove_circle_outline_rounded,
  ),
  LessonInfo(
    id: 'nakereba',
    title: 'Musieć – ～なければなりません',
    icon: Icons.assignment_turned_in_rounded,
  ),
  LessonInfo(
    id: 'nakutemo',
    title: 'Nie trzeba – ～なくてもいいです',
    icon: Icons.free_cancellation_rounded,
  ),  LessonInfo(
    id: 'teKara',
    title: 'Zaraz po – ～てから',
    icon: Icons.arrow_forward_rounded,
  ),
  LessonInfo(
    id: 'teRenyuu',
    title: 'Forma て – łączenie czynności',
    icon: Icons.link_rounded,
  ),
  LessonInfo(
    id: 'teImasu',
    title: 'Czynność ciągła – ～ています',
    icon: Icons.autorenew_rounded,
  ),
  LessonInfo(
    id: 'teMoi',
    title: 'Można – ～てもいいです',
    icon: Icons.check_circle_outline_rounded,
  ),
  LessonInfo(
    id: 'teIkenai',
    title: 'Nie można – ～てはいけません',
    icon: Icons.block_rounded,
  ),
  LessonInfo(
    id: 'teKudasai',
    title: 'Prośba – ～てください',
    icon: Icons.pan_tool_rounded,
  ),
  LessonInfo(
    id: 'naideKudasai',
    title: 'Prośba „nie rób” – ～ないでください',
    icon: Icons.do_not_disturb_rounded,
  ),  LessonInfo(
    id: 'maeni',
    title: '～まえに – przed',
    icon: Icons.history_rounded,
  ),
  LessonInfo(
    id: 'toki',
    title: '～とき – kiedy',
    icon: Icons.access_time_rounded,
  ),
  LessonInfo(
    id: 'kata',
    title: 'Sposób robienia – ～かた',
    icon: Icons.build_rounded,
  ),  LessonInfo(
    id: 'kute',
    title: 'Łączenie przymiotników – ～くて、～で',
    icon: Icons.merge_rounded,
  ),
  LessonInfo(
    id: 'ichiban',
    title: 'Stopniowanie – いちばん',
    icon: Icons.emoji_events_rounded,
  ),
  LessonInfo(
    id: 'yori',
    title: 'Porównywanie より・ほうが',
    icon: Icons.compare_arrows_rounded,
  ),
  LessonInfo(
    id: 'tai',
    title: 'Chęć zrobienia – ～たい',
    icon: Icons.favorite_border_rounded,
  ),
  LessonInfo(
    id: 'hoshi',
    title: 'Chęć posiadania – ほしい',
    icon: Icons.shopping_bag_rounded,
  ),
  LessonInfo(
    id: 'mashou',
    title: 'Zachęta – ～ましょう',
    icon: Icons.groups_rounded,
  ),
  LessonInfo(
    id: 'masenka',
    title: 'Propozycja – ～ませんか',
    icon: Icons.mail_outline_rounded,
  ),
  LessonInfo(
    id: 'poniewazKara',
    title: 'Ponieważ / から',
    icon: Icons.chat_bubble_outline_rounded,
  ),
  LessonInfo(
    id: 'karaMade',
    title: 'Od… do… – から / まで',
    icon: Icons.swap_horiz_rounded,
  ),
  LessonInfo(
    id: 'pozycja',
    title: 'Położenie względem czegoś',
    icon: Icons.place_rounded,
  ),
  LessonInfo(
    id: 'miecCos',
    title: 'Mieć coś – をもっています',
    icon: Icons.inventory_2_rounded,
  ),
  LessonInfo(
    id: 'dawanieOtrzymywanie',
    title: 'Dawanie, otrzymywanie',
    icon: Icons.swap_horiz_rounded,
  ),
  LessonInfo(
    id: 'nominalizacja',
    title: 'Nominalizacja こと・の',
    icon: Icons.rule_rounded,
  ),
  LessonInfo(
    id: 'sukiKirai',
    title: 'すき / きらい – stopniowanie',
    icon: Icons.favorite_rounded,
  ),
  LessonInfo(
    id: 'totemoAmari',
    title: 'Bardzo i nie bardzo',
    icon: Icons.tune_rounded,
  ),
  LessonInfo(
    id: 'demonstratives',
    title: 'Kore / Sore / Are',
    icon: Icons.visibility_rounded,
  ),
  LessonInfo(
    id: 'pytania',
    title: 'Pytania – spis',
    icon: Icons.help_outline_rounded,
  ),
  LessonInfo(
    id: 'narimasu',
    title: '～なります – stawać się',
    icon: Icons.autorenew_rounded,
  ),
  LessonInfo(
    id: 'opisywanie_stanu',
    title: 'Opisywanie stanu',
    icon: Icons.visibility_rounded,
  ),
];

const Set<String> _dedicatedGrammarTitles = {
  'Forma przecząca – ～ない',
  'Musieć – ～なければなりません',
  'Nie trzeba – ～なくてもいいです',
  'Zaraz po – ～てから',
  'Forma て – łączenie czynności',
  'Czynność ciągła – ～ています',
  'Można – ～てもいいです',
  'Nie można – ～てはいけません',
  'Prośba „nie rób” – ～ないでください',
  'Prośba – ～てください',
  '～まえに – przed',
  '～とき – kiedy',
  'Sposób robienia – ～かた',
  'Łączenie przymiotników – ～くて、～で',
  'Stopniowanie – いちばん',
  'Porównywanie より・ほうが',
  'Chęć zrobienia – ～たい',
  'Chęć posiadania – ほしい',
  'Zachęta – ～ましょう',
  'Propozycja – ～ませんか',
  'Od… do… – から / まで',
  'Położenie względem czegoś',
  'Mieć coś – をもっています',
  'Dawanie, otrzymywanie, pożyczanie i uczenie',
  'Nominalizacja こと・の + が すき・じょうず',
  'Wiele czynności – ～たり、～たりする',
  'Doświadczenie – ～たことがあります',
  'Forma łączna ～て',
  'Czasowniki',
  'Przymiotniki',
  '～なります – stawać się',
  'Komentowanie wyglądu',
  'Opisywanie stanu',
};

const Set<String> _coreGeneralTitles = {
  'Partykuły',
  'Przymiotniki',
  'Czasowniki',
  'Pytania – spis',
  'to, tamto, ten, ta, tamta itp',
  'Żywe\nNieżywe',
  'Stopniowanie',
  'Bardzo\nnie bardzo',
  'Ponieważ',
};

List<LessonInfo>? _cachedLessons;

List<LessonInfo> allLessons() {
  final cached = _cachedLessons;
  if (cached != null) {
    return cached;
  }

  final lessons = <LessonInfo>[..._coreLessons];

  var grammarIndex = 0;
  for (final section in grammarSections) {
    for (final topic in section.topics) {
      final current = grammarIndex++;
      if (_dedicatedGrammarTitles.contains(topic.label)) {
        continue;
      }
      lessons.add(
        LessonInfo(
          id: 'g_$current',
          title: topic.label,
          icon: topic.icon,
        ),
      );
    }
  }

  for (var index = 0; index < generalTopics.length; index++) {
    final topic = generalTopics[index];
    if (_coreGeneralTitles.contains(topic.label)) {
      continue;
    }
    lessons.add(
      LessonInfo(id: topic.id, title: topic.label, icon: topic.icon),
    );
  }

  for (var index = 0; index < numberTopics.length; index++) {
    final topic = numberTopics[index];
    lessons.add(
      LessonInfo(id: topic.id, title: topic.label, icon: topic.icon),
    );
  }

  _cachedLessons = List.unmodifiable(lessons);
  return _cachedLessons!;
}

LessonInfo lessonInfoFor(String id, {required String title}) {
  for (final lesson in allLessons()) {
    if (lesson.id == id) {
      return lesson;
    }
  }
  return LessonInfo(id: id, title: title, icon: Icons.menu_book_rounded);
}

bool isNumberTopicId(String id) {
  return numberTopics.any((topic) => topic.id == id);
}

String? numberTopicId(String label) {
  for (var index = 0; index < numberTopics.length; index++) {
    if (numberTopics[index].label == label) {
      return numberTopics[index].id;
    }
  }
  return null;
}

String? grammarTopicLessonId(String label) {
  final normalized = label.replaceFirst('\n', ' – ');
  switch (normalized) {
    case 'Forma łączna ～て':
      return 'forma_te';
    case 'Czasowniki':
      return 'formaProstaCzasowniki';
    case 'Przymiotniki':
      return 'formaProstaPrzymiotniki';
    case '～なります – stawać się':
      return 'narimasu';
    case 'Komentowanie wyglądu':
      return 'komentowanie';
    case 'Opisywanie stanu':
      return 'opisywanie_stanu';
    case 'Doświadczenie – ～たことがあります':
      return 'doswiadczenie';
    case 'Wiele czynności – ～たり、～たりする':
      return 'tatari';
    case 'Nominalizacja こと・の + が すき・じょうず':
      return 'nominalizacja';
    case 'Dawanie, otrzymywanie, pożyczanie i uczenie':
      return 'dawanieOtrzymywanie';
    case 'Położenie względem czegoś':
      return 'pozycja';
    case 'Forma przecząca – ～ない':
      return 'nai';
    case 'Musieć – ～なければなりません':
      return 'nakereba';
    case 'Nie trzeba – ～なくてもいいです':
      return 'nakutemo';    case 'Zaraz po – ～てから':
      return 'teKara';
    case 'Forma て – łączenie czynności':
      return 'teRenyuu';
    case 'Czynność ciągła – ～ています':
      return 'teImasu';
    case 'Można – ～てもいいです':
      return 'teMoi';
    case 'Nie można – ～てはいけません':
      return 'teIkenai';
    case 'Prośba „nie rób” – ～ないでください':
      return 'naideKudasai';
    case 'Prośba – ～てください':
      return 'teKudasai';    case '～まえに – przed':
      return 'maeni';
    case '～とき – kiedy':
      return 'toki';
    case 'Sposób robienia – ～かた':
      return 'kata';
    case 'Porównywanie より・ほうが':
      return 'yori';
    case 'Chęć zrobienia – ～たい':
      return 'tai';
    case 'Chęć posiadania – ほしい':
      return 'hoshi';
    case 'Zachęta – ～ましょう':
      return 'mashou';
    case 'Propozycja – ～ませんか':
      return 'masenka';
  }
  return grammarPlaceholderId(normalized);
}
String? grammarPlaceholderId(String label) {
  var grammarIndex = 0;
  for (final section in grammarSections) {
    for (final topic in section.topics) {
      final current = grammarIndex++;
      if (topic.label == label) {
        return _dedicatedGrammarTitles.contains(label) ? null : 'g_$current';
      }
    }
  }
  return null;
}

bool isCoreGeneralTitle(String label) {
  return _coreGeneralTitles.contains(label);
}

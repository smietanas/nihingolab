import 'package:flutter/material.dart';

import '../../data/grammar_sections.dart';
import '../../data/lesson_catalog.dart';
import '../common/info_screen.dart';
import '../common/placeholder_screen.dart';
import '../general/topic_lesson_screen.dart';
import 'doswiadczenie_screen.dart';
import 'forma_te_screen.dart';
import 'forma_prosta_screen.dart';
import 'adjective_comparison_screens.dart';
import 'te_form_screens.dart';
import 'time_sequence_screens.dart';
import 'desire_screens.dart';
import 'giving_receiving_screen.dart';
import 'kara_made_screen.dart';
import 'narimasu_screen.dart';
import 'nai_form_screens.dart';
import 'komentowanie_screen.dart';
import 'nominalization_screen.dart';
import 'opisywanie_stanu_screen.dart';
import 'position_screen.dart';
import 'possession_screen.dart';
import 'tatari_screen.dart';

Widget buildGrammarTopicScreen(GrammarTopic topic) {
  final label = topic.label.replaceFirst('\n', ' – ');
  switch (label) {
    case 'Forma przecząca – ～ない':
      return const NaiScreen();
    case 'Musieć – ～なければなりません':
      return const NakerebaScreen();
    case 'Nie trzeba – ～なくてもいいです':
      return const NakutemoScreen();
    case 'Zaraz po – ～てから':
      return const TeKaraScreen();
    case 'Forma て – łączenie czynności':
      return const TeRenyuuScreen();
    case 'Czynność ciągła – ～ています':
      return const TeImasuScreen();
    case 'Można – ～てもいいです':
      return const TeMoiScreen();
    case 'Nie można – ～てはいけません':
      return const TeIkenaiScreen();
    case 'Prośba „nie rób” – ～ないでください':
      return const NaideKudasaiScreen();
    case 'Prośba – ～てください':
      return const TeKudasaiScreen();
    case '～まえに – przed':
      return const MaeNiScreen();
    case '～とき – kiedy':
      return const TokiScreen();
    case 'Sposób robienia – ～かた':
      return const KataScreen();
    case 'Łączenie przymiotników – ～くて、～で':
      return const KuteScreen();
    case 'Stopniowanie – いちばん':
      return const IchibanScreen();
    case 'Porównywanie より・ほうが':
      return const YoriScreen();
    case 'Chęć zrobienia – ～たい':
      return const TaiScreen();
    case 'Chęć posiadania – ほしい':
      return const HoshiScreen();
    case 'Zachęta – ～ましょう':
      return const MashouScreen();
    case 'Propozycja – ～ませんか':
      return const MasenkaScreen();
    case 'Od… do… – から / まで':
      return const KaraMadeScreen();
    case 'Położenie względem czegoś':
      return const PositionScreen();
    case 'Mieć coś – をもっています':
      return const PossessionScreen();
    case 'Dawanie, otrzymywanie, pożyczanie i uczenie':
      return const GivingReceivingScreen();
    case 'Nominalizacja こと・の + が すき・じょうず':
      return const NominalizationScreen();
    case 'Forma łączna ～て':
      return const FormaTeScreen();
    case 'Czasowniki':
      return const FormaProstaCzasownikiScreen();
    case 'Przymiotniki':
      return const FormaProstaPrzymiotnikiScreen();
    case 'Komentowanie wyglądu':
      return const KomentowanieScreen();
    case 'Opisywanie stanu':
      return const OpisywanieStanuScreen();
    case 'Doświadczenie – ～たことがあります':
      return const DoswiadczenieScreen();
    case 'Wiele czynności – ～たり、～たりする':
      return const TatariScreen();
    case '～なります – stawać się':
      return const NarimasuScreen();
  }

  final description = topic.description;
  if (description != null) {
    return InfoScreen(
      title: label,
      body: description,
      menuIndex: 0,
    );
  }

  final lessonId = grammarPlaceholderId(label);
  if (lessonId != null) {
    return TopicLessonScreen(
      topic: LessonInfo(
        id: lessonId,
        title: label,
        icon: topic.icon,
      ),
    );
  }

  return PlaceholderScreen(title: topic.label);
}

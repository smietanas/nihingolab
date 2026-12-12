import 'package:flutter/material.dart';

import '../data/grammar_sections.dart';
import '../data/lesson_catalog.dart';
import '../data/number_lessons.dart';
import '../data/number_topics.dart';
import 'general/adjectives_screen.dart';
import 'general/cos_kiedys_screen.dart';
import 'general/days_of_week_screen.dart';
import 'general/demonstratives_screen.dart';
import 'grammar/doswiadczenie_screen.dart';
import 'grammar/forma_te_screen.dart';
import 'grammar/forma_prosta_screen.dart';
import 'general/imasu_arimasu_screen.dart';
import 'grammar/adjective_comparison_screens.dart';
import 'grammar/te_form_screens.dart';
import 'grammar/time_sequence_screens.dart';
import 'grammar/desire_screens.dart';
import 'grammar/giving_receiving_screen.dart';
import 'grammar/kara_made_screen.dart';
import 'grammar/nai_form_screens.dart';
import 'grammar/komentowanie_screen.dart';
import 'grammar/narimasu_screen.dart';
import 'grammar/nominalization_screen.dart';
import 'general/months_screen.dart';
import 'grammar/opisywanie_stanu_screen.dart';
import 'grammar/position_screen.dart';
import 'grammar/possession_screen.dart';
import 'general/particles_screen.dart';
import 'general/poniewaz_kara_screen.dart';
import 'general/question_words_screen.dart';
import 'general/suki_kirai_screen.dart';
import 'grammar/tatari_screen.dart';
import 'general/topic_lesson_screen.dart';
import 'general/totemo_amari_screen.dart';
import 'general/verbs_screen.dart';
import 'numbers/number_lesson_screen.dart';

Widget? lessonScreenForId(String id) {
  switch (id) {
    case 'particles':
      return const ParticlesScreen();
    case 'verbs':
      return const VerbsScreen();
    case 'adjectives':
      return const AdjectivesScreen();
    case 'forma_te':
      return const FormaTeScreen();
    case 'formaProstaCzasowniki':
      return const FormaProstaCzasownikiScreen();
    case 'formaProstaPrzymiotniki':
      return const FormaProstaPrzymiotnikiScreen();
    case 'narimasu':
      return const NarimasuScreen();
    case 'komentowanie':
      return const KomentowanieScreen();
    case 'opisywanie_stanu':
      return const OpisywanieStanuScreen();
    case 'doswiadczenie':
      return const DoswiadczenieScreen();
    case 'tatari':
      return const TatariScreen();
    case 'nominalizacja':
      return const NominalizationScreen();
    case 'dawanieOtrzymywanie':
      return const GivingReceivingScreen();
    case 'miecCos':
      return const PossessionScreen();
    case 'pozycja':
      return const PositionScreen();
    case 'karaMade':
      return const KaraMadeScreen();
    case 'tai':
      return const TaiScreen();
    case 'kute':
      return const KuteScreen();
    case 'nai':
      return const NaiScreen();
    case 'nakereba':
      return const NakerebaScreen();
    case 'nakutemo':
      return const NakutemoScreen();    case 'teKara':
      return const TeKaraScreen();
    case 'teRenyuu':
      return const TeRenyuuScreen();
    case 'teImasu':
      return const TeImasuScreen();
    case 'teMoi':
      return const TeMoiScreen();
    case 'teIkenai':
      return const TeIkenaiScreen();
    case 'teKudasai':
      return const TeKudasaiScreen();
    case 'naideKudasai':
      return const NaideKudasaiScreen();    case 'maeni':
      return const MaeNiScreen();
    case 'toki':
      return const TokiScreen();
    case 'kata':
      return const KataScreen();
    case 'ichiban':
      return const IchibanScreen();
    case 'yori':
      return const YoriScreen();
    case 'hoshi':
      return const HoshiScreen();
    case 'mashou':
      return const MashouScreen();
    case 'masenka':
      return const MasenkaScreen();
    case 'pytania':
      return const QuestionWordsScreen();
    case 'imasuArimasu':
      return const ImasuArimasuScreen();
    case 'sukiKirai':
      return const SukiKiraiScreen();
    case 'totemoAmari':
      return const TotemoAmariScreen();
    case 'demonstratives':
      return const DemonstrativesScreen();
    case 'days':
      return const DaysOfWeekScreen();
    case 'months':
      return const MonthsScreen();
    case 'cosKiedys':
      return const CosKiedysScreen();
    case 'poniewazKara':
      return const PoniewazKaraScreen();
  }

  for (final topic in numberTopics) {
    if (topic.id != id) {
      continue;
    }
    final info = LessonInfo(
      id: topic.id,
      title: topic.label,
      icon: topic.icon,
    );
    final numberLesson = numberLessonFor(topic.label);
    return numberLesson == null
        ? TopicLessonScreen(topic: info)
        : NumberLessonScreen(topic: info, numberLesson: numberLesson);
  }

  if (id.startsWith('g_')) {
    final index = int.tryParse(id.substring(2));
    if (index != null) {
      var current = 0;
      for (final section in grammarSections) {
        for (final topic in section.topics) {
          if (current == index) {
            return _grammarTopicScreen(topic);
          }
          current++;
        }
      }
    }
  }

  return null;
}

Widget? _grammarTopicScreen(GrammarTopic topic) {
  final label = topic.label.replaceFirst('\n', ' – ');
  switch (label) {
    case 'Forma przecząca – ～ない':
      return const NaiScreen();
    case 'Musieć – ～なければなりません':
      return const NakerebaScreen();
    case 'Nie trzeba – ～なくてもいいです':
      return const NakutemoScreen();    case 'Zaraz po – ～てから':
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
      return const TeKudasaiScreen();    case '～まえに – przed':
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

  final lessonId = grammarTopicLessonId(topic.label);
  if (lessonId == null) {
    return null;
  }

  return TopicLessonScreen(
    topic: LessonInfo(
      id: lessonId,
      title: topic.label,
      icon: topic.icon,
    ),
  );
}
